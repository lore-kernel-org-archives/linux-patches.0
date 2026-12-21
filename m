Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868963;
	b=E3R3GYqsgD6hpPWNGNaJkv3RKyi2YtD4GJZwrMkzpyN9r7azj87k+kRWzBQ7VrsTQYqN
	 skxDfXxtMUmdJq1DXrzo0bnTb61bWDCth21YA033R7Cls87Z54zU27kDj3ZNBGAgw9H15
	 mfd4NsX1QG08liFvgubRR4rQ+VWcgc2iVfPGJjXMPA9kItdghaUPTmMTO+RFiSm45AdgU
	 Keh9kN2lLG6phO2pVGacB2GYVX0XAQHNjYDwUmlRgRhxGNzzmV8p45wDp40LbdES4RB5Z
	 aEnXvtn86LXcQDV9TidmEodbDreK//heDhkfqORMehhFqokmAFV1ORV3BCyFZ4JJNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXAqtOKcYuUFa6MWQWT4fIu24g11GslOwkZVn1+v8XU=;
	b=FlnD6ciyzGU/GPczjxkHBmgrhj3LwhFbdzvan3k25kXvvaDeIuB6xylVmaSMeGBle5Xr
	 EESaWrEwtlxDJRoyJwdd3QaHyPECyp0+LX6ap7KLvA86ogc0Bfk0dsrj7EiWs+pWn9gS0
	 dWrFfdOINyIUahDQR9LFe1z0IuPIhNGkrbeAAfthGzrFIiBLHPWF/jtkx8YJUquhlHREc
	 1ZKB13AbclG/rRKYoJ0IuhJwQ2tSSvR8E798wg4y3d+cCWzqvP59yifQ/XeUgqh0JUR80
	 mmoc8V/ei/s/X5LLmZgBRci08t8pN8GfWK7IgUuHgCkR90/QxMbFlzDxi8MPVhybgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2emOHBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D89606A31A;
	Mon, 21 Dec 2026 16:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e2emOHBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274111F000D9;
	Mon, 21 Dec 2026 16:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868963;
	bh=tXAqtOKcYuUFa6MWQWT4fIu24g11GslOwkZVn1+v8XU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e2emOHBJ1rcalo2sFAabW9+PaNuG65PsVFTnvHZtK50NG0dwLVvlbDo2SMCnOW5uj
	 4N2eYWA/0J4sqWoGx0dqi0rAB2LFCpcEetjfkaIzfVZG3NTs3KoIie3yQApatl4xtr
	 88avJp1ZVd82OrmSDrhLEMfJiTj/Fc/1st83HgIg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 206/359] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Date: Mon, 21 Dec 2026 16:51:46 +0100
Message-ID: <20261221155110.852778688@linuxfoundation.org>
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

From: Timo Keller <tkeller@linux.ibm.com>

commit f4688a0803ff99d90b1e391bc9678fcc2fa5aa26 upstream.

UVIO_SUPP_UDEV_INFO refers to UVIO_IOCTL_UDEV_INFO_NR, which does not
exist. The enum value is named UVIO_IOCTL_UVDEV_INFO_NR. The macro is
not used in the kernel, so the typo went unnoticed, but any userspace
using it fails to compile.

Use the correct enum value.

Fixes: ea9d97163523 ("s390/uvdevice: Add info IOCTL")
Cc: stable@vger.kernel.org # 6.5+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/include/uapi/asm/uvdevice.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -96,7 +96,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_RETR_SECRET		UVIO_IOCTL(UVIO_IOCTL_RETR_SECRET_NR)
 
 #define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)


