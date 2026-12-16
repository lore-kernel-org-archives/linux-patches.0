Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435720;
	b=xzdX3UA9SOiOkruzkAr1ZKPAjYsoykDa6cHceQBUAVRcMBWGk+7KaI+FCHeDxMKIxtKw
	 vE93AyEVopvMJQMCZ9qvxy4o0q1c8eGsTOFm3PGC/wyWyizwCKIltHu57DgZMAvAQHz61
	 ZVaKXZRkKgfnAAGxKhUWc6sjM1n4ncCQP1EerW1MYWemRi6LAWvz4VERzdd6nQbT6muUg
	 cmVkQNB4OorbsqxcC75Z5CbH7MrJNoTWfCy9JNVnyL1CL6dK8lI+bHqV5txOS88/G5hos
	 ZGYa6EghJ4YxIoU/UOMWQ0sIvuRqkU9iP5Mn7ZKb7MmRXUMEadQkvZtpqiKTvvUsDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0txLocbuPDqUrONh6mOAAQaqMES0qF/dJsZ689tpxzU=;
	b=Bj3CRe9d36EYrJFjFyhMLYWl2XScTTzzjTiQsjAufzLOq57HuQ+vv7W0UL6k0raPd4MC
	 HmVVTEDd9fY0orOClcwnPDYkLzZKWQe+gqYu89FxPMiv6nHsF+6gRYja2quVkLquP4wxD
	 MbxCfi+MNmIwSIY/3SH7/CGdORii92+upfloBDAYvrowN+uziDNBqv6m13GF/aoV+f/k0
	 59Fga/ih2e63hBoGQJ65Z8luuhLVpy4+K+Dv3sKpcexso3Amx1rUwcMONNr+z7bEEeUbC
	 03ySh7kD5KBnVNS20r4RbJXs7v6L4IvQhQWhXHD1tLhLwgXeVYEmIeZZeVmjSfyySrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHML8jZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9258E606A31D;
	Wed, 16 Dec 2026 15:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xHML8jZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79F81F01567;
	Wed, 16 Dec 2026 15:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435720;
	bh=0txLocbuPDqUrONh6mOAAQaqMES0qF/dJsZ689tpxzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xHML8jZUcNSlLSbO6XUJbZxxh6Gb+x3xhjt4gIWZfcmvZ0VF86v3I7K/pvjC2RmHs
	 TM5CPs7GIzxdE3iJ2iFo3rP5ak7Stu7JutJzqB1uM2KT4rnKj5W8oqltMIAsfGUhoY
	 d3pB3zHa2JEo79uoTGsSKzFr/HSW+B/0GZTouL4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 7.3 0800/1124] lib/crypto: gf128hash: Link libgf128hash before libaes
Date: Wed, 16 Dec 2026 15:49:01 +0100
Message-ID: <20261216145402.860487534@linuxfoundation.org>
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

From: Eric Biggers <ebiggers@kernel.org>

commit bfe0952fd05673193cf5fafab8c2e2c5899b9d69 upstream.

Move libgf128hash above libaes in lib/crypto/Makefile so that
gf128hash_mod_init() runs first when both libgf128hash and libaes are
built-in.

This is relevant to the AES-GCM FIPS self-test, which previously didn't
use the architecture-optimized GHASH code in this case.

Fixes: fbdb43c0007b ("lib/crypto: aes: Add FIPS self-tests for GCM and CCM")
Cc: stable@vger.kernel.org
Acked-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Antonio Quartulli <antonio@mandelbit.com>
Link: https://patch.msgid.link/20261129200245.146503-3-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 lib/crypto/Makefile |   58 ++++++++++++++++++++++++++--------------------------
 1 file changed, 30 insertions(+), 28 deletions(-)

--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -21,6 +21,36 @@ libcryptoutils-y				:= memneq.o utils.o
 
 ################################################################################
 
+# The AES-GCM support in libaes uses libgf128hash.  Link libgf128hash before
+# libaes so that the libgf128hash initcall runs first when both are built-in.
+obj-$(CONFIG_CRYPTO_LIB_GF128HASH) += libgf128hash.o
+libgf128hash-y := gf128hash.o
+ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
+CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
+libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
+libgf128hash-$(CONFIG_ARM64) += arm64/ghash-neon-core.o \
+				arm64/polyval-ce-core.o
+
+ifeq ($(CONFIG_PPC),y)
+libgf128hash-y += powerpc/ghashp8-ppc.o
+quiet_cmd_perlasm_ghash = PERLASM $@
+      cmd_perlasm_ghash = $(PERL) $< $(ppc64-perlasm-flavour-y) $@
+$(obj)/powerpc/ghashp8-ppc.S: $(src)/powerpc/ghashp8-ppc.pl FORCE
+	$(call if_changed,perlasm_ghash)
+targets += powerpc/ghashp8-ppc.S
+OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
+endif
+
+libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
+libgf128hash-$(CONFIG_X86) += x86/ghash-pclmul.o \
+			      x86/polyval-pclmul-avx.o
+endif # CONFIG_CRYPTO_LIB_GF128HASH_ARCH
+
+# clean-files must be defined unconditionally
+clean-files += powerpc/ghashp8-ppc.S
+
+################################################################################
+
 obj-$(CONFIG_CRYPTO_LIB_AES) += libaes.o
 libaes-y := aes.o
 ifeq ($(CONFIG_CRYPTO_LIB_AES_ARCH),y)
@@ -154,34 +184,6 @@ libdes-y					:= des.o
 
 ################################################################################
 
-obj-$(CONFIG_CRYPTO_LIB_GF128HASH) += libgf128hash.o
-libgf128hash-y := gf128hash.o
-ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
-CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
-libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
-libgf128hash-$(CONFIG_ARM64) += arm64/ghash-neon-core.o \
-				arm64/polyval-ce-core.o
-
-ifeq ($(CONFIG_PPC),y)
-libgf128hash-y += powerpc/ghashp8-ppc.o
-quiet_cmd_perlasm_ghash = PERLASM $@
-      cmd_perlasm_ghash = $(PERL) $< $(ppc64-perlasm-flavour-y) $@
-$(obj)/powerpc/ghashp8-ppc.S: $(src)/powerpc/ghashp8-ppc.pl FORCE
-	$(call if_changed,perlasm_ghash)
-targets += powerpc/ghashp8-ppc.S
-OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
-endif
-
-libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
-libgf128hash-$(CONFIG_X86) += x86/ghash-pclmul.o \
-			      x86/polyval-pclmul-avx.o
-endif # CONFIG_CRYPTO_LIB_GF128HASH_ARCH
-
-# clean-files must be defined unconditionally
-clean-files += powerpc/ghashp8-ppc.S
-
-################################################################################
-
 obj-$(CONFIG_CRYPTO_LIB_MD5) += libmd5.o
 libmd5-y := md5.o
 


