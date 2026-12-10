Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911554;
	b=1Wixg8yWMCldu4ZgxlKwQbZV+/780Q+buJyJ5GCK+1MSZTzunNxKqz4bXcUuv9m7GQz7
	 uMRo7iGleNHsehiLWpKZtExsjrX1oS7i6SO8CfeQq8O0+/8H2+nSt+zYG8MJ7sTwQair3
	 2BWutvqEaR/wtHyQwW1wRy+zQGRmGy+E576p59fYcZfUUtKggETcw0nYnzwaf68+RhzL0
	 Ggpr32rldmH7aWN23eqM5nMq3qZrKsqq37LS2s0fo0Hu0TDwhb/UJJ0f9xaF8IHlldG2D
	 H6NYQYAoF1U9xd8oJEJirGtfJJpyw1JHjWuMEFSLtAAJ576uS0yIpPqXtBIKvgfBLiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fh/nHP95APdOcYWfD9Zzwe+c1vyP9ePeCJnAUplHvFg=;
	b=orXc6Rw0twYM2ei4IgC9kFwV+FEj0HEcOR4RaoeS3C0BXXGCh8vStTMWxMo2CcOFyCZT
	 F4jM5QoxeOmziTS3trmS/w8g8JUm9kyx+hQu1bHDu/IIjSN9XB4jE2Q1qWx1QjGnGUfgT
	 asX9LurO1GsHCfxZCmX5ENrzUna7peE42mHILFXO/l0dcdp/Tabit8OJenzAOHu5YwSIR
	 m3g4N0H4bYImbwPcubs0gYSdSzJQ4YI27zD/gDpThL42l7C4g4TwB8k1ljE5P5Zee2h3Z
	 XaPax4f2ydS/tVHWmwMKfyV5XH0ekYqXxUrEXmzV4gsMUenQHwXBBzaxFuWnMvEcTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbbZoqfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7122606A6B3;
	Thu, 10 Dec 2026 14:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbbZoqfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6EC1F00AD9;
	Thu, 10 Dec 2026 14:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911554;
	bh=fh/nHP95APdOcYWfD9Zzwe+c1vyP9ePeCJnAUplHvFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rbbZoqfdRfMj4jcTF0ykWSHZTlw1ipeWIAkD4Zl8X+SLf5ebNXd6x/wn0oqbCQyL9
	 gsKpm/QYtMLWPcRNV1f5XgkqhgnecDxcSoM60BwgA4/5RW4uUTn3nyA26ujoBELcNB
	 sNiXOtKGLvys3D4GFUD9iFklFlvDI/eUygobuxFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	KaFai Wan <kafai.wan@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH 7.3 508/509] selftests/bpf: Skip compare_text subtest when stdout is not saved
Date: Thu, 10 Dec 2026 14:40:55 +0100
Message-ID: <20261210134036.826878811@linuxfoundation.org>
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

From: KaFai Wan <kafai.wan@linux.dev>

commit 7ebf808caa76c500d52a714f7dc39a1f4952c4d3 upstream.

stdio_hijack_init() does not set subtest_state->stdout_saved when
running with -v in non-parallel mode, since output goes straight to
stdout. In that case subtest_state->log_buf is left NULL, so the
compare_text_mismatch subtest crashes when inspecting it. Skip it when
stdout was not saved.

Fixes: bd71904697c6 ("selftests/bpf: Add compare_text_to_expected() helper")
Signed-off-by: KaFai Wan <kafai.wan@linux.dev>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261012140202.2754552-4-kafai.wan@linux.dev
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c |   18 ++++++----
 1 file changed, 11 insertions(+), 7 deletions(-)

--- a/tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c
+++ b/tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c
@@ -203,14 +203,18 @@ void test_prog_tests_framework_compare_t
 	}
 
 	if (test__start_subtest("compare_text_mismatch")) {
-		err = compare_text_to_expected("line two\n", "line one\n");
-		fflush(stdout);
+		if (!env.subtest_state->stdout_saved) {
+			test__skip();
+		} else {
+			err = compare_text_to_expected("line two\n", "line one\n");
+			fflush(stdout);
 
-		ASSERT_EQ(err, -1, "mismatch_rc");
-		ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "-line one",
-				  "diff_has_expected");
-		ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "+line two",
-				  "diff_has_actual");
+			ASSERT_EQ(err, -1, "mismatch_rc");
+			ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "-line one",
+					  "diff_has_expected");
+			ASSERT_HAS_SUBSTR(env.subtest_state->log_buf, "+line two",
+					  "diff_has_actual");
+		}
 		test__end_subtest();
 	}
 }


