Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436624;
	b=J19AaT+kEvLGdRswvonuN8uCrgvRdII5V5nJSa8uGpsiqilFcOAPrhaSJZXHvW/Cy5QC
	 MUDDtWiurqIY8eJ6T3VWpuwB9sE2JrE8JLG7bTJx3GcJijwH4Bz1BhcLzElghjlgi3B7q
	 Ds0brl3gjELQ0M1DHbo9hYFAfMNryyRD2/f6R76f9Hzjcw0eHhp0IFYsGz+JL6sP2S3ta
	 /kezmIpm+W4fchxZwZKVTRjUaiMadqEU625Bofyghn/85ekRVjXO1NIP4TI9UJgMP4esz
	 vyQNxC0vhV50SahauMxndldlRT5/RlgwjIUJNw7Vn0mtY0K3ovRBKn9mPWc0tfSxGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XNP4pzE5AlVW6ONr4erT7ozgIlPJbZ3TpQtbbEvA6Ms=;
	b=DgBoXXgyhpwwxalw5fqIgO7TWjHt/deknah/QUhe5N8FyFN0L0sU+xQ5OfyAhnBEbNnq
	 vVu07oS2iMuPTSpxliYI44BVP/jE8qKf//HdxQxbLTDCxCOUmG/ftSo7W2e6QTZHbdYLq
	 8ojCWcTbXjq3tDwfqShKjB5im07xX/ddeoq3eNy75vh8fxi3EERf/+u7VSqks9ENVJc4U
	 eAr8Rf9qbsuuVJyTgePlY9ZYAdkvR3eUh9lU+DjkJworWdRbMfvA0IYbuG3MSPO81B5ff
	 Z8YiVBASAn/XIPEb9EDFokH6IWOo+LBeoybnvXgz5fp0ea3MsETmgTdpP737DMewgog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="P/toZI3f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A624606A31D;
	Wed, 16 Dec 2026 15:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P/toZI3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A5A1F01562;
	Wed, 16 Dec 2026 15:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436623;
	bh=XNP4pzE5AlVW6ONr4erT7ozgIlPJbZ3TpQtbbEvA6Ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/toZI3fTRU+S5TNuH+LleemPWW7RsB6etmN5viKsDpR+auVEJiyD8VuaRHdGa2xJ
	 LIAv+i/g1HX9qAzqtQVHBNZW3ZmaI5nbtGpwtDpdLUTRUXj0DcIyEp0Kmrwuk2m8SZ
	 UvuswI2xRzBQdIv6MmoIO7rvi76iR+AGzNSFIMWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1105/1124] selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
Date: Wed, 16 Dec 2026 15:54:06 +0100
Message-ID: <20261216145410.534482535@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Chris Down <chris@chrisdown.name>

[ Upstream commit af8b797b745780ff011d38e3fe6aeae775248242 ]

Add a test to test_cpu that writes values to cpu.uclamp.min and reads
them back, checking that they are rounded to two decimal places and
that malformed or out of range values are rejected.

Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: f7d2a428108d ("cgroup: Preserve sign for fractional input")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/cgroup/config     |    4 +
 tools/testing/selftests/cgroup/test_cpu.c |   71 ++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+)

--- a/tools/testing/selftests/cgroup/config
+++ b/tools/testing/selftests/cgroup/config
@@ -2,5 +2,9 @@ CONFIG_CGROUPS=y
 CONFIG_CGROUP_CPUACCT=y
 CONFIG_CGROUP_FREEZER=y
 CONFIG_CGROUP_SCHED=y
+CONFIG_CPU_FREQ=y
+CONFIG_CPU_FREQ_GOV_SCHEDUTIL=y
 CONFIG_MEMCG=y
 CONFIG_PAGE_COUNTER=y
+CONFIG_UCLAMP_TASK=y
+CONFIG_UCLAMP_TASK_GROUP=y
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -809,6 +809,76 @@ cleanup:
 	return ret;
 }
 
+static int test_cpucg_uclamp_parse(const char *root)
+{
+	static const struct {
+		char *input;
+		char *expected;	/* NULL if the write must fail */
+	} cases[] = {
+		{ "12.34", "12.34\n" },
+		{ "50", "50.00\n" },
+		{ "0.125", "0.13\n" },
+		{ "0.999", "1.00\n" },
+		{ "100.01", NULL },
+		{ "abc", NULL },
+		{ "0.5000000000000", "0.50\n" },
+		{ "0.123456789012", "0.12\n" },
+		{ "0.99999999999999999999", "1.00\n" },
+		{ "0.0000000000000000000000000000000000", "0.00\n" },
+	};
+	int ret = KSFT_FAIL;
+	char buf[64];
+	char *cpucg;
+	int i, err;
+
+	cpucg = cg_name(root, "cpucg_test");
+	if (!cpucg)
+		goto cleanup;
+
+	if (cg_create(cpucg))
+		goto cleanup;
+
+	if (cg_read(cpucg, "cpu.uclamp.min", buf, sizeof(buf))) {
+		ret = KSFT_SKIP;
+		goto cleanup;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		err = cg_write(cpucg, "cpu.uclamp.min", cases[i].input);
+
+		if (!cases[i].expected) {
+			if (!err) {
+				ksft_print_msg("%s was accepted\n", cases[i].input);
+				goto cleanup;
+			}
+			continue;
+		}
+
+		if (err) {
+			ksft_print_msg("%s was rejected: %s\n", cases[i].input,
+				       strerror(-err));
+			goto cleanup;
+		}
+
+		if (cg_read(cpucg, "cpu.uclamp.min", buf, sizeof(buf)))
+			goto cleanup;
+
+		if (strcmp(buf, cases[i].expected)) {
+			ksft_print_msg("%s reads back as %s", cases[i].input,
+				       buf);
+			goto cleanup;
+		}
+	}
+
+	ret = KSFT_PASS;
+
+cleanup:
+	cg_destroy(cpucg);
+	free(cpucg);
+
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cpucg_test {
 	int (*fn)(const char *root);
@@ -823,6 +893,7 @@ struct cpucg_test {
 	T(test_cpucg_nested_weight_underprovisioned),
 	T(test_cpucg_max),
 	T(test_cpucg_max_nested),
+	T(test_cpucg_uclamp_parse),
 };
 #undef T
 


