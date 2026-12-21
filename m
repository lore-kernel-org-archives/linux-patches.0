Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869840;
	b=e1xxbzVjqjkbUQ6+f4/jCQueTCLKqdFT3T5Admy5MHkJ7IO5ppTcsp51zLQrGYhPbnxQ
	 nPzBsjsoR5VKtiNRd36lLBdlAcMZsvQtix8XOWyxu4XLhOMjNPHp0wTwvU7J2Hg721+BF
	 kOp9qR7TccbasCK8hhIfeAwlzKlIsyjtxsrXfqLzOnFJ8X32SuasVLEGy7tQ+FWxjrHNX
	 nN0onvuxvCzhL0BwdFLzd71Msn+6zSKEUtkmpexrbF5ZqdpoOOTt61kafFt9RUsYPF0aG
	 /dD9wz2uf64h9bbJ25oGGyHKFEIO/tg+85QptrWFUtQOoVkN2GHFNWk4CrXIm8yrPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0I4tZFUyqE/+YeRY4JsURh/63/CfFn70SlIvPl/GAnw=;
	b=mFvTt8abg/OgTjP5yfo0wDDEVf80D2MC5pUlrLTGw8LgQTRzva5i+fL2G/ZnbM14AGm9
	 VWY/hGAaHy2aFgn88nZYmVDCknqRTPteyCSdwRDzbamPhJLUI41/ruhVB+et9fAkEpnKP
	 CEw1Vn8h3mIOWrmQMqX4KnqYkhX30CnLrjlsMufKS+hl82pnaKwjjBR5Yt/n5DcrOFQ/5
	 X8e3riSYz/RyXGiIDwWzhKbPupZXUajmpLSpm6xJEIGdU43SXxJ8lspqaJbiLf5Y2VMwM
	 d1jBlVohC8OEr2M+zGL1pYgosBPntKmFAzbpxPTVrrH6zikgAOyEM1Y3//Bv4Tht4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t4zJlGbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243AF606A31A;
	Mon, 21 Dec 2026 16:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t4zJlGbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FE21F000DA;
	Mon, 21 Dec 2026 16:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869840;
	bh=0I4tZFUyqE/+YeRY4JsURh/63/CfFn70SlIvPl/GAnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t4zJlGbga/trxnMJOZWzRme66/uEh6i5F7LJTw7bxGxnW2zurRTNsa4Qk0VGgB+Mp
	 O+h30q6tWnHC6pYMn9eOK+3C0pH1gh2rVXVot7uzAIZRQi0hfkxp36nrTDez2L/GWK
	 hb5QMYVyKehAIBii0z/Rcq0oVK0ZfUiA2F/4ovTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 6.18 197/336] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Date: Mon, 21 Dec 2026 16:52:18 +0100
Message-ID: <20261221155107.949767830@linuxfoundation.org>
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


