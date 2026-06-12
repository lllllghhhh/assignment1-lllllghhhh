#include "unity.h"
#include "../../examples/autotest-validate/autotest-validate.h"
#include "../../assignment-autotest/test/assignment1/username-from-conf-file.h"
#include <stdlib.h>

void test_validate_my_username()
{
    const char *hardcoded_username = my_username();
    char *conf_username = malloc_username_from_conf_file();

    TEST_ASSERT_EQUAL_STRING_MESSAGE(
        hardcoded_username,
        conf_username,
        "The username returned by my_username() does not match the contents of conf/username.txt"
    );

    free(conf_username);
}
