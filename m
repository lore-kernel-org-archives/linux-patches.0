Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440198;
	b=f2ylAIScVFZw1JccfaRhNIAbs1oKyb4eunnulHcN2MWLRyTloq7ap5InZTi6KLS68zGI
	 2odRYY3mQImxFmDeCjtDRTX2n4tQNwSakuRciuMwjVJZ8WyjkLzJlzBPonGmq6QjvpYNs
	 fh3i5t+po0xbFWvXl/1MO5Si73DTE/KfCXdWmr7zk8GpMw2FtR0VmxCg1zhxAxJyf3Pet
	 JIiU3YLZRoOeC2aUrZd8uc1DozkzuB7BMEDt2jrUsW4GYo5erg9unveznsHGRmJbdmTZ+
	 Z0bonKeK8yjL6bAhNZtWZIqsBxKAGkMydPrq2UGdWmSYU5QNFETyNt3ybfLC3JYPPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pMBi8UZU9GMuKQQ70kSf7QWPx1GemVCdFbwu0vSFVq8=;
	b=qxRQ+icNw89F2YhD6OpQj1/AT5jO4h02uxqlk91VWw99+ZzeFpO5UD6Dv+WPncWgzuFP
	 v/7ndchWFGUVni6uQrP2JqryQPSz+fvJIe+RKNsdFA3ZDFZFQRp3vr4DvLujbTZew2FS3
	 0JIvBhnCiu5Q0ji4WF9WeN97hetEyHs07GY9dScUjuBtyGWYQUqi/5hdg0Eg/9qZRBFi7
	 WLBgNElZrMKDLlWL1fEbqJxpGLxI3Cu1mUtrmNU3P+4peUu0B2Xt9Pl4TtTetO3NgDqeC
	 HRVzz7gyZ4WdID9jOCL/yy6C2CMexqCS8gwV4yBTQ1dbfJ0qgW8DFOXNQlfrVIW1kaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bui8qwWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BEF60A2619;
	Wed, 16 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bui8qwWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D614D1F01567;
	Wed, 16 Dec 2026 16:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440198;
	bh=pMBi8UZU9GMuKQQ70kSf7QWPx1GemVCdFbwu0vSFVq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bui8qwWaSpGTQZt/6rrPHIBFDvugpumoVOC7gAmYKoHDpNbl1EPKEVv7GX6/v9V4D
	 Wv4JHxPeIcn7/g8JWzVifDBr9U9HhevRFBK+FpifMeZ9+GYiHbYCo4SOw1ty/M4/Go
	 f3XKnesKyC2x2XF9bDNiHAy/yhT9gCEu8QVQb4MU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 960/986] selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
Date: Wed, 16 Dec 2026 15:53:39 +0100
Message-ID: <20261216145352.000084446@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -807,6 +807,76 @@ cleanup:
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
@@ -821,6 +891,7 @@ struct cpucg_test {
 	T(test_cpucg_nested_weight_underprovisioned),
 	T(test_cpucg_max),
 	T(test_cpucg_max_nested),
+	T(test_cpucg_uclamp_parse),
 };
 #undef T
 


