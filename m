Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910185;
	b=jKEpO1DBimJt8cywHdYKtCNnX4UdNy+61t97fcgvd8A2ndxevdo4ARyDCdF9+DiVnXaD
	 3ArPd5gEPTZ0QVVvwB3N1bmkr4Y7n14tHrO9UnuvjtdJG8G18YA16z/k9Gu1x2ocENknP
	 qc5utl7vGnmLKRQZ7UwXXFOVwy/YG1gmfrwNywHq1WAyCBipnsXiVIQFyeZuNOmW0hGAZ
	 hOoKd5w7zUvERMUE9TWaKyz8pXys6flLE2INrP9Co+alQNBXzl8UqzrZ7QkqAxHxi1EEG
	 57RoSHg2F9muk3z8j+qjNJs59aT3nvIZpYFO+22slmNjmCUE46f43HDTvE8o35XR76A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fvuupbc36VdfklmVlbRfJFhKSgNXMdEeULJzlPEj8fs=;
	b=Tqx+qB4E7i65o4XdUhMBjU9u6u/2c3CpjNEDqQuPpG8PtYUJLz3E0zSOI9kX5cKJ+jMF
	 pXHwLMwAUlvjv7Gfvp8gvHWnJT8SLA2TiPehTPGJNuWbTaU2p6cIG3Pz9pwuHAYo397VU
	 qnLBAc4MoJgEIJIWEFRJmaaNa9qhHrLftmI7KhfZaSCyzqLrfrfwGKBJYrtOz/yvSs/zG
	 vxIMFbGG9ukSplrdVnfHtQVsXbka1Bs/emx3HjYwXUCOCnQqFs91i7tb7j5zOeQUFVs9n
	 7YNdxj9xIINza6AZtpENScrcbTs57hR8aE1scNfny+8B1Aw62peOjIckAzzcMNTjPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRDBj62k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBE6606A31A;
	Thu, 10 Dec 2026 13:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRDBj62k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB521F0092B;
	Thu, 10 Dec 2026 13:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910185;
	bh=Fvuupbc36VdfklmVlbRfJFhKSgNXMdEeULJzlPEj8fs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BRDBj62kcjsT+Yzdz9JMKnvpZhTeGlOMnIn7uHVbSIEIZzuXSxus+cDxuGlBa3MJ1
	 85qShqFqF7nnvqo0mzjyfAQSgOZ//kCjSNNpsdaCFFzgXrUprhbUFG4aVhK7GMQXI1
	 qo3bR2V7pHP7ZkMFUOLhHl6CkOR62/dw0rF/TSZg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH 7.3 023/509] selftests/bpf: Add compare_text_to_expected() helper
Date: Thu, 10 Dec 2026 14:32:50 +0100
Message-ID: <20261210134023.885384185@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ihor Solodrai <ihor.solodrai@linux.dev>

commit bd71904697c64fe88e83322a79f8e6e68d0306d1 upstream.

Some selftests generate text (such as BTF dump) and check it against
an expectation committed nearby.

There is no shared way to do that. prog_tests/btf_dump.c assembles an
"awk ... | diff -u" pipeline and hands it to system(). Any other test
wanting the same behaviour needs to reproduce both the comparison and
the reporting of a mismatch.

test_progs captures per-subtest output by pointing the stdout and
stderr FILE * globals at a memstream. But a child process inherits
descriptors, not the globals. So the "| diff -u" goes to the console
instead of the subtest log and is absent from the failure report.

Add a helper that compares two strings and runs diff(1) on mismatch,
properly relaying the output to stdout. Add tests for the helper.

Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
Link: https://lore.kernel.org/r/20260828215207.3105313-2-ihor.solodrai@linux.dev
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c |   23 +++++
 tools/testing/selftests/bpf/testing_helpers.c                 |   43 ++++++++++
 tools/testing/selftests/bpf/testing_helpers.h                 |    3 
 3 files changed, 69 insertions(+)

--- a/tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c
+++ b/tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c
@@ -191,3 +191,26 @@ void test_prog_tests_framework_expected_
 		}
 	}
 }
+
+void test_prog_tests_framework_compare_text(void)
+{
+	int err;
+
+	if (test__start_subtest("compare_text_match")) {
+		err = compare_text_to_expected("same\n", "same\n");
+		ASSERT_EQ(err, 0, "match_rc");
+		test__end_subtest();
+	}
+
+	if (test__start_subtest("compare_text_mismatch")) {
+		err = compare_text_to_expected("line two\n", "line one\n");
+		fflush(stdout);
+
+		ASSERT_EQ(err, -1, "mismatch_rc");
+		ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "-line one",
+				  "diff_has_expected");
+		ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "+line two",
+				  "diff_has_actual");
+		test__end_subtest();
+	}
+}
--- a/tools/testing/selftests/bpf/testing_helpers.c
+++ b/tools/testing/selftests/bpf/testing_helpers.c
@@ -562,3 +562,46 @@ int stack_mprotect(void)
 		       PROT_READ | PROT_WRITE | PROT_EXEC);
 	return ret;
 }
+
+int compare_text_to_expected(const char *actual, const char *expected)
+{
+	char exp_path[] = "/tmp/selftest_expected.XXXXXX";
+	char act_path[] = "/tmp/selftest_actual.XXXXXX";
+	char buf[512], cmd[128];
+	int exp_fd, act_fd;
+	FILE *p;
+
+	if (!strcmp(actual, expected))
+		return 0;
+
+	exp_fd = mkstemp(exp_path);
+	act_fd = mkstemp(act_path);
+	if (exp_fd < 0 || act_fd < 0) {
+		fprintf(stdout, "output differs, no temp file for a diff\n");
+		goto out;
+	}
+
+	dprintf(exp_fd, "%s", expected);
+	dprintf(act_fd, "%s", actual);
+
+	snprintf(cmd, sizeof(cmd), "diff -u '%s' '%s'", exp_path, act_path);
+	p = popen(cmd, "r");
+	if (!p) {
+		fprintf(stdout, "output differs, '%s' did not run\n", cmd);
+		goto out;
+	}
+	while (fgets(buf, sizeof(buf), p))
+		fputs(buf, stdout);
+	pclose(p);
+
+out:
+	if (exp_fd >= 0) {
+		close(exp_fd);
+		unlink(exp_path);
+	}
+	if (act_fd >= 0) {
+		close(act_fd);
+		unlink(act_path);
+	}
+	return -1;
+}
--- a/tools/testing/selftests/bpf/testing_helpers.h
+++ b/tools/testing/selftests/bpf/testing_helpers.h
@@ -63,4 +63,7 @@ int testing_prog_flags(void);
 bool is_jit_enabled(void);
 int stack_mprotect(void);
 
+/* Runs diff(1) on mismatch */
+int compare_text_to_expected(const char *actual, const char *expected);
+
 #endif /* __TESTING_HELPERS_H */


