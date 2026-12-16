Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438139;
	b=K1o88YGTjyJiTeR4Rr5iIn1LOLWGqaVJiTZcFNDU9u3t75Mhrqe0n0WxX5imDTtHScOu
	 hCO76XHL6pWGfc8JU7pYBUYcmWokI0/sJWjt1ejsyQr5uVC9I6VmoxpH0190PL+CI9aoL
	 vNTzDRqtxBjT/717vyeCuYCpHKHm0lgde0OTAUAfYjiM+sqGq4gc+oZ5iOdrm1jsND0LW
	 gwn3suXGz9ZTXVKCgW+rlzvVDLBRGjMPjjFZu9eFS4vofFRf0uk11MQxP98OTVybof4RV
	 S7sN+t7FH0MmmC09A7B6YhCXUJ7zG+OW4esepDowlONyk+gMRvf3vBOtcKDMnyN++ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bWfE7SYnrA4We2ldTBFDWfRb4TWDCfwq1O56PDj7+YY=;
	b=jW7Wa33RlcIm+oRdtTNFr5Hem5rd5CR665gLC+YOR2L5pLvPU547b5Jmqu7EsPBMOt4A
	 HqAENnQT7nvJZ75bTbglauhv97sv5SemjviE+Fg+K0IbZObyGaUrirDc3vwLBk0Mvgdu2
	 /WOhUMoCRT0WN8+Eb17KEgb9vdOmZTn/51O3rZv9F3y2js+Oy3D1DGI8qo30i/RGtLSWR
	 nD640D04cT1rEkgAq8CeY2P/iw0C4AnAdGEU6d0UkqS3aGtWZUMqbxmALXgPPmXMyR0se
	 Ez0rTXMNf26zcFLOtebzrX4SPfNsddK+LxQHR/lSWHXxw1ReZYG41E+uetilAvLrwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0CmJQhMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C81606A320;
	Wed, 16 Dec 2026 16:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0CmJQhMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759E11F00936;
	Wed, 16 Dec 2026 16:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438139;
	bh=bWfE7SYnrA4We2ldTBFDWfRb4TWDCfwq1O56PDj7+YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0CmJQhMtPQ+ogf9tkG7PAXzIzGkRTd50syjKvnR71MIIaEvJG2qPexNxU33olXWMC
	 CPmRiDiqjdGYnXMCzgLdMLcaxfBE32ibTcpw8azuJ3ccnqf/HR20z9n2jKxYfklQmj
	 FR2Ue7pZ4j+9hInSr5ipaXivLjaKB54uIH3Uq2do=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Michael Ellerman <mpe@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.18 237/986] selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule
Date: Wed, 16 Dec 2026 15:41:36 +0100
Message-ID: <20261216145335.110017682@linuxfoundation.org>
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
index f02cc8a2e4ae3..79f3a509da494 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -178,11 +178,15 @@ else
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
index b175e94e1901d..aeab9366d09bf 100644
--- a/tools/testing/selftests/powerpc/Makefile
+++ b/tools/testing/selftests/powerpc/Makefile
@@ -56,11 +56,12 @@ override define INSTALL_RULE
 	done;
 endef
 
-emit_tests:
+override define EMIT_TESTS
 	+@for TARGET in $(SUB_DIRS); do \
 		BUILD_TARGET=$(OUTPUT)/$$TARGET;	\
 		$(MAKE) OUTPUT=$$BUILD_TARGET COLLECTION=$(COLLECTION)/$$TARGET -s -C $$TARGET $@;\
 	done;
+endef
 
 override define CLEAN
 	+@for TARGET in $(SUB_DIRS); do \
diff --git a/tools/testing/selftests/powerpc/pmu/Makefile b/tools/testing/selftests/powerpc/pmu/Makefile
index 7e9dbf3d0d092..3aca10223f0ff 100644
--- a/tools/testing/selftests/powerpc/pmu/Makefile
+++ b/tools/testing/selftests/powerpc/pmu/Makefile
@@ -37,7 +37,7 @@ override define RUN_TESTS
 	done;
 endef
 
-emit_tests:
+override define EMIT_TESTS
 	for TEST in $(TEST_GEN_PROGS); do \
 		BASENAME_TEST=`basename $$TEST`;	\
 		echo "$(COLLECTION):$$BASENAME_TEST";	\
@@ -46,6 +46,7 @@ emit_tests:
 		BUILD_TARGET=$(OUTPUT)/$$TARGET; \
 		$(MAKE) OUTPUT=$$BUILD_TARGET COLLECTION=$(COLLECTION)/$$TARGET -s -C $$TARGET emit_tests; \
 	done;
+endef
 
 DEFAULT_INSTALL_RULE := $(INSTALL_RULE)
 override define INSTALL_RULE
-- 
2.53.0



