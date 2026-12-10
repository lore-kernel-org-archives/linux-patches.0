Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917877;
	b=Tb/gnW91m2fopUnOLBbGIsit9uuJPG+qSH4Yof8AwnjHeFnhpzwNIjksMtzVs/RphGX7
	 32UoGn4EJD2iBMXXQW4D/QJAhIY1iSOCVAsVGMKwoFSTUPwvfUv7Ty6MCE8U31gLSlRpq
	 HACBMFZgpfAiVKWvch4Wqn8ctAl86Juht5Yo2NXkKIJKiboyZn9+zMFUKihy1tiTAwLK6
	 uoinrL4puSVAjifU2ApL6zKdPstFoB45PDoqYLdtUy3INHeysZR9fuINf1aflxR+DZyj1
	 qHrCnsi1sO03FNDJVSkKvkmndIZD+H8W50zXxUxWLjeDJPYuApUvphoGxdUt//z8hpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UMy7viVvnzcf3HDmlwx0+W7iUGexigNvvpJb8TIWWg=;
	b=g6LviX0g9Z/ZbBVi+pnNavxp54vuoymlFk2l1HWR9awpbL4u88LG1FVDyRRs8bLUEsBY
	 qDf/3Mlc6j/qeaxjnTr0dD6omI4ERfHr3p7stZjG6g+cFqBw3283fugc2rZEh1OMvc6VS
	 2pJqN/Fr+9GLTLlC62Ur3PXr726sf61GSPB3VeCkHHlhq1uw4cEAFht9TWkZ4ISrmbhQp
	 YStkIMEv7jd8lLhq2Zv44ppVjbKUPGcxxHFiySzAj4MMUZ4j5yVygsXF8V9ft98Z85AWt
	 ATdLjxM2PL/KGB/VamXVU4nSZy8TOCodqKOV/oinI/2DDeKU8qWuU75YbZ1fiEKUACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDpKgokX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CAE606A31A;
	Thu, 10 Dec 2026 15:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDpKgokX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3B91F0092B;
	Thu, 10 Dec 2026 15:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917877;
	bh=6UMy7viVvnzcf3HDmlwx0+W7iUGexigNvvpJb8TIWWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rDpKgokXQCLLKEM6IDojbz424l6ZrAP7eo9d5SDelIwRLKwLcJQgfe+FLL/MgYGNr
	 rylHEQi+dgp7YQhFv382rhSfdePb1sEJNiEbss78MEAyWH2rpsRz3M7u55naMbQUMj
	 0++rU3AVvl/5qJ+ExW6hpXY/oKlESCsCU7dS6fSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Masahiro Yamada <masahiroy@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 384/443] kbuild: refactor cc-option-yn, cc-disable-warning, rust-option-yn macros
Date: Thu, 10 Dec 2026 14:39:47 +0100
Message-ID: <20261210134030.293382656@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Masahiro Yamada <masahiroy@kernel.org>

commit b55da84759c8c21ec0c7441c519fc1d07dc4c65c upstream.

cc-option-yn and cc-disable-warning duplicate the compile command seen
a few lines above. These can be defined based on cc-option.

I also refactored rustc-option-yn in the same way, although there are
currently no users of it.

Signed-off-by: Masahiro Yamada <masahiroy@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Link: https://lore.kernel.org/r/20241009102821.2675718-1-masahiroy@kernel.org
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
[nathan: Drop rust-option-yn hunk, it does not exist in this tree]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.compiler | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/scripts/Makefile.compiler b/scripts/Makefile.compiler
index 980fead7e0ebf..21c2808e47ead 100644
--- a/scripts/Makefile.compiler
+++ b/scripts/Makefile.compiler
@@ -53,13 +53,11 @@ cc-option = $(call __cc-option, $(CC),\
 
 # cc-option-yn
 # Usage: flag := $(call cc-option-yn,-march=winchip-c6)
-cc-option-yn = $(call try-run,\
-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS) $(1) -c -x c /dev/null -o "$$TMP",y,n)
+cc-option-yn = $(if $(call cc-option,$1),y,n)
 
 # cc-disable-warning
 # Usage: cflags-y += $(call cc-disable-warning,unused-but-set-variable)
-cc-disable-warning = $(call try-run,\
-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS) -W$(strip $(1)) -c -x c /dev/null -o "$$TMP",-Wno-$(strip $(1)))
+cc-disable-warning = $(if $(call cc-option,-W$(strip $1)),-Wno-$(strip $1))
 
 # gcc-min-version
 # Usage: cflags-$(call gcc-min-version, 70100) += -foo
-- 
2.53.0



