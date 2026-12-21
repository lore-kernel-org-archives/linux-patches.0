Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868576;
	b=KHByJQI5U7hCTuHIuCXSqm2ZjWd2G9PNitPGoIRGwOjRmJJ+w1bYOVsShI5+lbgxnSez
	 hg2j4f673vlE30t8exSVIBDUwQKV/xYSYaAM5Fv02XO3eb1lOSFDbs5KFy4eAKTONWQKK
	 3pTSjIL9/qb5oIJAyV8tajjFzkAarjm1XO1U0Wd7uHGnfvd40z+li7/1Yzv+9soUiXCZJ
	 kiflYJ5cSqWYGkOe2pNItNxQjIOFOzVVQR+dh6xPeFfdratj2TYlpEtHcp9gXJrpp5Hgn
	 y/1mWB8lMvi6ZOOpHBIsXeB8oyxKO7RJAamAr1uaAaURoLEIpzpeyN8XZV2+DlDwZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwxI2hYgt2siLEEmn99VEBdomZDZ0gHx2Fxirg51Ro4=;
	b=C0qK9rsTW1RcU1MROZEetjXFbjhroR6919ptD5TH1DxUHtVtcRh8oUup7OpesUaoBDVy
	 JLkugU/p/GjpD8TjCT/dMGjdvZLocPEzaPYqtx/KIidgXlpvYHJl0jTULWM8d4rj/Svgu
	 dzsnq99I2C9lxGmBsIWn8oo/DVHdjsDAjp2JVEETqYPgiiWn+KjpdsdPjV2sVA8PVeleS
	 e1CmPOh40uvpKKT0Wgg4ah4VHNnoONJaTo8bBc4jBLv25k9c6Kto9th9Jvna23GPqmHBZ
	 IIMt89f2nsPE163bF+KBnqmTdCQydt35pWGIVOJ8YqyY9JJZCaH/kYli17f8opzZ+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WzP6mdl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A4606A31A;
	Mon, 21 Dec 2026 15:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WzP6mdl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8BEA1F000D9;
	Mon, 21 Dec 2026 15:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868576;
	bh=TwxI2hYgt2siLEEmn99VEBdomZDZ0gHx2Fxirg51Ro4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WzP6mdl9/yToPQJWc4UIqfBSd0bg5+FZaKUyJ5WlZ5VMnhiF5FF2KlZmEmDDpCxqA
	 wnbtDzfnVrlq3ha1ApQHBiprFKE4LtNWlMGTYSfS2kbxR/9aOyrsPvpbfOK3RnUmhU
	 +eqQtJcx76KG9M+UQGSlJX0/s/OETRaa5TEvkMBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thorsten Blum <blum@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 052/359] init: fix early boot crash with bare initrd/initrdmem params
Date: Mon, 21 Dec 2026 16:49:12 +0100
Message-ID: <20261221155107.220470977@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -28,6 +28,9 @@ static int __init early_initrdmem(char *
 	unsigned long size;
 	char *endp;
 
+	if (!p)
+		return -EINVAL;
+
 	start = memparse(p, &endp);
 	if (*endp == ',') {
 		size = memparse(endp + 1, NULL);


