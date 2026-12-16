Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436108;
	b=ZYVj38k8Co+GamMeI6HZcBZtMBkmACf4EUtMKiQ1feLXkDdM+nG0MuMAurqwe4J4K42+
	 QK73+pRgCzlEkhfiKkcoAg17G9H92F300KXOuUayO6N1MNyb6hMXYAiZLDXMPFa14j5PU
	 vABM5cB3NqFXZjJ8JvBWmY2gxI6VQr8+o4zFXSrwBGquhTgKurEa4TXfzcHDSemvFjwEq
	 Iyq51P5jB2olGZk79tPu3hapdYHDvJQR+oj/12pLy0mtdwWHQ7v+83y5jDXpY4glYNUIq
	 ty4QqBvnnSk1A+QsiNsW1zxEjNwpeB6rdEDmMWNXb8rCZ2ncx1y9WxxTxGTMG8rIQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F0q8Rkt5+mNJ0QlTKvpayz5Am1XqlTdWoYusq+JIbZQ=;
	b=ytq5srWixmC3+JKyO5ODoqk0d8AO+nqayhiL/YcuP8u5hvrUPSE1Lj5aS1FyFtIvohWE
	 jNI2wOMSQc4FZLqaI73bW7DQeu9yZYI6XHK37MOsuP68CTWOVB8SG6V3bS3GoT3ynoGo+
	 I1Og3HLhGI1R6Mx1Jd/qO75V2oZ0dIQ8a7OEEOMpZVnNSv8dCUoolIZsaiTBkvu4/x1Uc
	 O4/KHvRxi5hZsTl1WxIhcNBtCtISxeUVNl1e1h3s+YQMnr0tIEyMcjPPhUyEJ/oicc89V
	 4KAwL/VIBR3lkEeM4RRLADuWf9jfBOAk5FPDIjcKq3CiytrcNCaCq0uMsWbSbW7KTrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K8mxiCFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0C9606A31D;
	Wed, 16 Dec 2026 15:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K8mxiCFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ECEE1F00936;
	Wed, 16 Dec 2026 15:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436108;
	bh=F0q8Rkt5+mNJ0QlTKvpayz5Am1XqlTdWoYusq+JIbZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K8mxiCFMh1MT33LKtEqEbX3PFVAleZbn3LA0Y1getUU3Tc1hI90SbyMefhN4ISXJG
	 SCiSe15ERs7hUfDIihZcVaNrI/jKJQtuf8VvbPVCM0Dgq9LCFhxn1ENXjQ/pruoxI2
	 zr/OOqC9OzBHuoRaQwowzRDZKrH2FMwmp6X/m3kY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0937/1124] nvme: guard nvme_strlen() against all-space strings
Date: Wed, 16 Dec 2026 15:51:18 +0100
Message-ID: <20261216145406.273284718@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 5819086dff9a5662425f45997fc95ca0e62379be upstream.

nvme_strlen() strips the space padding from Identify Controller string
fields without checking the remaining length. A device returning an
all-space Model Number or Firmware Revision, which the NVMe spec's
space padding rules allow, drives the index below zero and reads memory
before the start of the buffer; with an all-space serial number in
front of the model the walk keeps going into the preceding fields. The
negative length then reaches dev_err() as a %.*s precision, which the
kernel clamps to zero, so the field also prints empty.

Stop the loop at the start of the string, like wwid_show() already
does.

Fixes: 2f0dad1719cbb ("nvme: add bug report info for global duplicate id")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/nvme.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -728,7 +728,7 @@ static inline struct request *nvme_cid_t
  */
 static inline int nvme_strlen(char *s, int len)
 {
-	while (s[len - 1] == ' ')
+	while (len > 0 && s[len - 1] == ' ')
 		len--;
 	return len;
 }


