Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440794;
	b=jzvzB/DWv3nYDd2lab9ND8t5WD+ghzFqplo/CzXJ0G8yrhOyhg0l5gww2RTii3/JD4Rg
	 PFeDJC7u3kXfUTBahBbr2bWKObEPQFNXz48m49Rqeh4o0ckhlkq8CMIGQkE96p3DIjlsz
	 oP9V21tdz/fB+vyVIlzfUHwUuIJ7yH+ES9ZH0GV9slziFaEVLaOTgi2Ss+6ZTQLNEYPTo
	 hsn2yCoNBD5TmLIpoVCND53K1ml5+a+Rc5pcxdg8Qt9w1SXUnXY8zb+E2fHE+MnJ/ktci
	 c5G4kyZgVbK/6oHG+ToTw9vKC6FqzE/ugJyoxxDpS5Ho9a+YQIaxBW0UTwgHflAm7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOvHSH8+oN4QADDk0zOiYOyRKiQRZte77qc0ucAYmz4=;
	b=wxq0NOuN/XrIPf3/eXZLyoea3uSUhTPhmPXjq3oGBqmgyLTRnKQ4ZpdC2kNVdds5YYVp
	 gVuRsKuB7QXKcDzyerwgZbmB2i21BVc3iMpbaQZTtXRSfadtyCWFxyzqo8VV3sQG7t4+V
	 dD/UDJDTK93sacpIsMF22huSiBaFkcn/VjWY7tpUQu5+mvssKKC67//F62vNIeQUIfNFy
	 V9tVfCbFHssG7rouzUVSpTXS5dBh/h6Jx2dn3M/wZ3Fq103Lr8yNTEAj2mEm814Zkcb3a
	 +aMDhXo5rlhzJAASrqrGs/yaaBXhkwx3qsw1XnNYPpGnmI9CQQHozX2y/ovY7FB1jHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vluhIt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D035606A322;
	Wed, 16 Dec 2026 17:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vluhIt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0DC1F00936;
	Wed, 16 Dec 2026 17:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440794;
	bh=XOvHSH8+oN4QADDk0zOiYOyRKiQRZte77qc0ucAYmz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0vluhIt8MYWs62jhpTgxtcgFvhSeNUHPY1K0Lo4xT5NKwG7suUYRctaDwYFMqOMXD
	 YR1qoe4XfFEsqfzbRfJD5L8fI0gYPHFMuF5TYnkZcLjDrk0uw68w4NCFUfZ7ErsNV2
	 xsPeIOqmLuoS4so5d6peS8nQYWH3jL3nkpkSaH4k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adriana Kobylak <anoo@us.ibm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 196/747] tools/bootconfig: Makefile: Create destination directory
Date: Wed, 16 Dec 2026 15:44:26 +0100
Message-ID: <20261216145311.027907611@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Adriana Kobylak <anoo@us.ibm.com>

[ Upstream commit 8a0224da5f808694b1fd0d00e26f0c8dcad179b5 ]

The DESTDIR path may not be available to the caller, such as
when compiling the bootconfig tool from a Yocto native recipe. If
the parent directory exists but bindir does not, install instead
creates an executable file named after the directory.

Create the destination directory before installing bootconfig.

Link: https://lore.kernel.org/all/59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 566c3e0ee561f..86c14e6fdcf11 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:
-- 
2.53.0



