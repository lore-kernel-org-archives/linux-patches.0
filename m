Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442881;
	b=ysiJRVRtdGPvR4QwAuJI1hLxZCQeU41snnMDlT++dG7VHQRi1pWY96voWIXnbiOaQgp7
	 eWzBHRlqkvKCcZ+JitS44PxlKz3AiRlrsf5HvqFQGWp4qv/kwWZxXSVUxUbCuRbaAsxp0
	 jiZDdPUdRB5OtTiTbqlVjJLMcohbVRMKL5t3oyd0Iw+h4UswIOC9/gHz0QaCxlDKXjaVo
	 rANmaGNw0OWA75rdA7tbe8jerQs77FR9N5yFwkLVdUXXcKR/jjeWuX5r+faacKE/XjFRh
	 CpBo1xf7T6aljHBnQv+aM/B03qsIOTqWgZ4nvb5NROp3Vszrc72wrknjjHaf4JngZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/VAlF48lDgXFqBdoOneqIxranHGApjnQr+8lYcvslZg=;
	b=xUrOROR9yIQhtSyFCN7LRREJKA0pKu7JkuazGUoZnqd01nkXiZg3RefkNKMzUhgyn/CW
	 Mz8OK2twYUCtZvtvxUjmt0dCpeeMGmP780fby7GehAmmUP7hrJSQG96aPMzx7OWr9IPgZ
	 oRUK99qwey+OkRzYXP4oui9V718TtZ364ze8h9mXK8TpRmzAxxOpYxEgMH7JC8yYY+Lso
	 I4YPRe0wT5PUqyZKrRVOp1dwI3Z8bCva3Cfy/OLzDsyNZBeKP3Z1KRmE8kdUOqa75OlRs
	 37lPAycUEHgzdM6c9Y9bQY2Dqkf5ytqc6YogTVU8T7Ti0QHkvymyQPVXOrPBLlf3uRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05rTheln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7697606A321;
	Wed, 16 Dec 2026 17:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05rTheln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295301F01565;
	Wed, 16 Dec 2026 17:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442881;
	bh=/VAlF48lDgXFqBdoOneqIxranHGApjnQr+8lYcvslZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=05rTheln7XXb7uRcH2g++iJUwSrlmZuL47A1vSkTKTicYPyOc/MAN/2LwUuRaSleN
	 STuhvGhIfObJNoGvavSrtfoFrYgwntjAwq0EJwuaGWRG5aANNTJLdT1wJvY/UIxL1m
	 yDrG9wuNomTgDn8UWP33FbH/qqxryGhAH95fqq2c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Michael Ellerman <mpe@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 193/631] selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule
Date: Wed, 16 Dec 2026 15:46:09 +0100
Message-ID: <20261216145259.276273751@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

[ Upstream commit 6648db997a0b8223fefbee3b4d5391c0d90d0422 ]

The powerpc Makefiles include lib.mk and then define their own
emit_tests rule, so every selftests build that includes powerpc warns,
on any architecture:

  Makefile:60: warning: overriding recipe for target 'emit_tests'
  ../lib.mk:183: warning: ignoring old recipe for target 'emit_tests'

lib.mk used to keep the recipe in an EMIT_TESTS variable that Makefiles
could override, as they still do with RUN_TESTS, INSTALL_RULE and
CLEAN. Commit d4e59a536f50 ("selftests: Use runner.sh for emit
targets") dropped the variable, and commit 58b33e78a317
("selftests/powerpc: Fix emit_tests to work with run_kselftest.sh")
then replaced the powerpc EMIT_TESTS definitions with rules.

Bring EMIT_TESTS back in lib.mk and override it in the powerpc Makefiles
again. Mark the lib.mk recipe with '+', so that the powerpc sub-makes
still get the jobserver, as they did when $(MAKE) was in the rule
itself. The emitted test lists don't change.

Fixes: 58b33e78a317 ("selftests/powerpc: Fix emit_tests to work with run_kselftest.sh")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Michael Ellerman <mpe@kernel.org>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261103232307.1924618-3-sashal@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/lib.mk               | 6 +++++-
 tools/testing/selftests/powerpc/Makefile     | 3 ++-
 tools/testing/selftests/powerpc/pmu/Makefile | 3 ++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 01db65c0e84ca..9206bdf1bbf45 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -134,11 +134,15 @@ else
 	$(error Error: set INSTALL_PATH to use install)
 endif
 
-emit_tests:
+define EMIT_TESTS
 	for TEST in $(TEST_GEN_PROGS) $(TEST_CUSTOM_PROGS) $(TEST_PROGS); do \
 		BASENAME_TEST=`basename $$TEST`;	\
 		echo "$(COLLECTION):$$BASENAME_TEST";	\
 	done
+endef
+
+emit_tests:
+	+$(EMIT_TESTS)
 
 # define if isn't already. It is undefined in make O= case.
 ifeq ($(RM),)
diff --git a/tools/testing/selftests/powerpc/Makefile b/tools/testing/selftests/powerpc/Makefile
index 7ea42fa02eabd..23f3929ca70b8 100644
--- a/tools/testing/selftests/powerpc/Makefile
+++ b/tools/testing/selftests/powerpc/Makefile
@@ -59,11 +59,12 @@ override define INSTALL_RULE
 	done;
 endef
 
-emit_tests:
+override define EMIT_TESTS
 	+@for TARGET in $(SUB_DIRS); do \
 		BUILD_TARGET=$(OUTPUT)/$$TARGET;	\
 		$(MAKE) OUTPUT=$$BUILD_TARGET -s -C $$TARGET $@;\
 	done;
+endef
 
 override define CLEAN
 	+@for TARGET in $(SUB_DIRS); do \
diff --git a/tools/testing/selftests/powerpc/pmu/Makefile b/tools/testing/selftests/powerpc/pmu/Makefile
index 48edd0af66f1e..28266a5c6ab55 100644
--- a/tools/testing/selftests/powerpc/pmu/Makefile
+++ b/tools/testing/selftests/powerpc/pmu/Makefile
@@ -36,7 +36,7 @@ override define RUN_TESTS
 	done;
 endef
 
-emit_tests:
+override define EMIT_TESTS
 	for TEST in $(TEST_GEN_PROGS); do \
 		BASENAME_TEST=`basename $$TEST`;	\
 		echo "$(COLLECTION):$$BASENAME_TEST";	\
@@ -45,6 +45,7 @@ emit_tests:
 		BUILD_TARGET=$(OUTPUT)/$$TARGET; \
 		$(MAKE) OUTPUT=$$BUILD_TARGET -s -C $$TARGET emit_tests; \
 	done;
+endef
 
 DEFAULT_INSTALL_RULE := $(INSTALL_RULE)
 override define INSTALL_RULE
-- 
2.53.0



