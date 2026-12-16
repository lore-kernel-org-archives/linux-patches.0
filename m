Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442757;
	b=zWNnzQ+KvYknyjJplk0VSa3/3ebSyMxKMFjTma1wVo2j393bSaH+4YTdFP9+ppLKxsKB
	 CVT6ynOo+8xT2Ymn0nxMNz71OiVw/OIVgnImHoX7zxRgCuKWgQ5gZTMpLj2/exZk+ewhW
	 ElKThyvsS3wml6AU9KvZsmstFkd2+dwuS9cLA5W3nnmo96VPHJYpNjp8efghq2xvuVbHm
	 3H4sLYZdb08eWR9mwquc1z3OLCz5EPxeDXwQbPuIt2jKidSFsuNDrvCin6ks///0iZRp3
	 LmbQwwH7vvrhECFjPHz0f4juLIS96cGZvOcKcgRKxz8St6q95kDdeMqdziCo9TjUQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y3FtwpIcsUADHlRHqrIJwZlYrOp/GXRr4nWiHzuNsxs=;
	b=AindYE99Qeykg789bZAVqmrGsQ/EiG4mTMf0Ck6IcNI0Lw2NWOsa64kaWn1flCXerLCk
	 vQTVhvOf6l7kqwWb65fITk9ouQzZyUJ2IHOSm9WzYUwhY/ARrXJTFF11gwcNl9kau8iUJ
	 QoGqCEWP80PKFhqGprY41qrqJwagq/qXxFhjVkkL5BL737SEesX72A1cFXXVhOVxGJj+C
	 mpWrDJvjbxAonBkNLOww2mKbp4BXQdhXxKS+WTDHVdKC3mywego9gTO4y9f6024rHzLrw
	 QZzUbKyUM+JeNf55P93Id3m3foYXN5nRc3Q8vs0nC4jf9JssUGNLQC0UFij0uAZhL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yOlS9++b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA65606A31D;
	Wed, 16 Dec 2026 17:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yOlS9++b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18191F00936;
	Wed, 16 Dec 2026 17:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442757;
	bh=y3FtwpIcsUADHlRHqrIJwZlYrOp/GXRr4nWiHzuNsxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yOlS9++bjtayKV+b9LjYBS7nTVpPWsqogDnUvR7OLW8oRjNMv13Pn13q4XdRHC5Cb
	 bCHBOyoWziirx3ut2jMAMthifK3ns+sIvBrSVS+qrlDEhzdPTZcmZ4B96Ehir4v2n7
	 dDrK0c43OYxkVL/MyFm67BozLiW1Svefp8Dfk2zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adriana Kobylak <anoo@us.ibm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 149/631] tools/bootconfig: Makefile: Create destination directory
Date: Wed, 16 Dec 2026 15:45:25 +0100
Message-ID: <20261216145258.087973781@linuxfoundation.org>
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



