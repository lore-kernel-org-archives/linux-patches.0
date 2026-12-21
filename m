Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869445;
	b=JHU3B8F9QW9+Fz2N9G8EuRg3B2QCUIjJPxI5ACLdPtvuWfCviQWKJoWJOD4XGwKRaQ48
	 7xdPyiJZxNe9GEEEdYoiV/jllgNi3ByDC4bWpP7Iuf/UM375ahppFxVBrpdo0Is2NeoMo
	 phqVNwuBRTQcQB2VNx1VGi5dg/jqGvYmJlv2pEvgG/NMP+5gTwPAHfhfWo50eBi5e5iCN
	 EjqQR3EmbzU3+xfohe4O8IRnq+ki2+4j/VtEm9ThiMbTdVktdhxRzJkRYpc+xkNiLYZ/m
	 0VqYL+Hhc/rKafHXAeay4lKI4Dti+FJmV7KHln3OxhXMks4ZZeKEQkwo0Py3XJh/LYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0lXqWRf6Y2PNzQ8AUYuG2/RyyLk0VlCVZ67YZdiCoiw=;
	b=CNVbKQSV0MeTr3VT8bbZyzoIKUwL/qyqNrDbCBKmUQIfrwjxgyuxyzHMUnQ3ekZBfmFv
	 IMtXFUfBJekGCLn9i6I6nuTaAaP1Ypye31Evc26tgUGiqFHkK5igy1/52AMGuV5hAfFF3
	 8m5YHDEt3SyfQ6gfB18RVEOYH9tCZleMFpL54IhrsX8dWY0o9M5vVfjSzxt+2+TNJ5pp2
	 hC8CYSTLxbdboKTGI6xhlh6WLl05IpIdt4QgzIFsrf/gCrjQ574FKhuRNC+4eVvJXs+9U
	 wReH/hBb2HXW4VVlbMvLKSzFOdnvsQQnw3GsaOGpZoGjD/xU/vQFY+qtYDK1HcFomLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ATwYBJVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896F2606A333;
	Mon, 21 Dec 2026 16:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ATwYBJVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B431F000D9;
	Mon, 21 Dec 2026 16:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869445;
	bh=0lXqWRf6Y2PNzQ8AUYuG2/RyyLk0VlCVZ67YZdiCoiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ATwYBJVX7pCPDV/BU1jwnhOFubFwtlM8Hfxv++mbC7l2gjdcYp9i3k5gu7Oh0SZ8g
	 zJAvafLsrqS8256B2Y97GD9bfEyJ2hphCHNwZpAvQZs8OZtcNRwqjMD5KRMj1A4rvk
	 oobtukVJww35IpX+VePp9O7R6V2WdPeYxYoZW280=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thorsten Blum <blum@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 040/336] init: fix early boot crash with bare initrd/initrdmem params
Date: Mon, 21 Dec 2026 16:49:41 +0100
Message-ID: <20261221155104.258092736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Thorsten Blum <blum@kernel.org>

commit 26289d1bbb08835f45651a192b7b8c6b9bf73e06 upstream.

When a bare initrd or initrdmem parameter is specified on the kernel
command line without the '=' separator, early parameter parsing passes
NULL to the corresponding handler, which forwards it to memparse() and
can crash the system during early boot.

Reject a NULL argument in early_initrdmem() by returning -EINVAL so
early parameter parsing reports the malformed option instead.

Fixes: 229c55ccb487 ("arch: Move initrd= parsing into do_mounts_initrd.c")
Cc: stable@vger.kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261212122703.283531-2-blum@kernel.org
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 init/do_mounts_initrd.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/init/do_mounts_initrd.c
+++ b/init/do_mounts_initrd.c
@@ -53,6 +53,9 @@ static int __init early_initrdmem(char *
 	unsigned long size;
 	char *endp;
 
+	if (!p)
+		return -EINVAL;
+
 	start = memparse(p, &endp);
 	if (*endp == ',') {
 		size = memparse(endp + 1, NULL);


