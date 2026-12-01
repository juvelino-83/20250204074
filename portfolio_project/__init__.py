from django.db import connections
from django.db.backends.base.base import BaseDatabaseWrapper
from django.db.backends.mysql.base import DatabaseWrapper
from django.db.models.base import Model
from django.db.models.sql.compiler import SQLInsertCompiler

BaseDatabaseWrapper.check_database_version_supported = lambda self: None
DatabaseWrapper.check_database_version_supported = lambda self: None

_orig_as_sql = SQLInsertCompiler.as_sql


def _as_sql_no_returning(self, *args, **kwargs):
    self.returning_fields = []
    return _orig_as_sql(self, *args, **kwargs)


SQLInsertCompiler.as_sql = _as_sql_no_returning

_orig_model_save = Model.save


def _patched_model_save(self, *args, **kwargs):
    _orig_model_save(self, *args, **kwargs)
    if self.pk is None:
        using = kwargs.get("using") or "default"
        conn = connections[using]
        with conn.cursor() as cursor:
            cursor.execute("SELECT LAST_INSERT_ID()")
            row = cursor.fetchone()
            if row and row[0]:
                setattr(self, self._meta.pk.attname, row[0])
                self._state.adding = False


Model.save = _patched_model_save