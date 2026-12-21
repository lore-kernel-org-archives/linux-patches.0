Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868961;
	b=G8JMcGpo7rXXsawwEeurKrvlvOQggmcWYyWq9Jy5Z3UPmyMGj92cwf8L+wDjNxa68xzO
	 B4re8RUtM7t3N5Z00gpholaMxvUILHFSMUv2IPskYWVU3C+e1VdFcybZkLb2opODG3sTA
	 hMeQMaVsTfzcwNkS2ZzsqwE+7hGWzDptqQCJ9o2KL+LQk9S/yf4MnR/CSlLuoaFwcnAuu
	 6Kt50wqMGJuenYwtJFaUjU5A2LLoC85+/aICuD40fiLFi8NZ818ozMaOsK1Vofu07j9qb
	 uOAaQ/CWGtljnRrf1Tiqr88dp7umK1EktcbGrgFIg9v5ReKkk6YdkY94FKhhE0qYY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wZRkYCSUjWGs2mp/fGXGCKURiFlAaR2YvuFG5I2dxuo=;
	b=hZjs6AnAUiIocrCY4QGuS+xP2QqT6Yk5Z4pfNOAbYFBN6GDy6UNLpesSGiK16Z350FnN
	 8rfItLhJunhSscMTwNoThL4vUC7gQ94XdKz5ceRH/FxEdHQ3vY6YaoYGD5wsdryp5/dGU
	 GYApV6FP2Ln2OkGWJFzoqV/tXr+saCf9FJGx3oEqnXkiEwJ0WFRTZVrqhrtWUuShbepUv
	 GS4WpGH35ZA3QXD2mvSQRS0CX7AZg7F4oTFb+L63NHtmXhmZxrO9Y3fbgE5ew89XZF2Ck
	 hfxSc1HP85NbrWLNczvi7U/M2yY20w1GhSBeMPjh6yQZVOgYjvCL0HtnKLDQiubL/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+5bwSPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CE1606A31A;
	Mon, 21 Dec 2026 16:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+5bwSPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96701F000D9;
	Mon, 21 Dec 2026 16:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868961;
	bh=wZRkYCSUjWGs2mp/fGXGCKURiFlAaR2YvuFG5I2dxuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p+5bwSPo4ZvQEBbXj0IlSob6AOdDofJUgCPrR/+juNkToZfg6vGs8MUidqmgqH0ce
	 6vSFCL3UOCFbKmtQFfLgQjVpWYDrK0Qbo4ghSDPaMkjFQ/rgKdU7SIz5anuRspKK5N
	 9E40RbKgu4E2wRcOMbmnaG25UdIvdPqitl6/5cQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 205/359] s390/uvdevice: Fix UVC bit for retrieve secret ioctl
Date: Mon, 21 Dec 2026 16:51:45 +0100
Message-ID: <20261221155110.827402110@linuxfoundation.org>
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

commit 469ba189fa834858a7202f567fca2ee1ba09384b upstream.

The retrieve secret ioctl is mapped to the retrieve attestation
measurement UVC bit instead of the retrieve secret UVC bit. As a result,
supp_uv_cmds reported by the info ioctl shows the retrieve secret ioctl
as supported by the Ultravisor based on the availability of the
attestation UVC, not the retrieve secret UVC.

Use BIT_UVC_CMD_RETR_SECRET.

Fixes: 99961593e364 ("s390/uvdevice: Add Retrieve Secret IOCTL")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/char/uvdevice.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/s390/char/uvdevice.c
+++ b/drivers/s390/char/uvdevice.c
@@ -40,7 +40,7 @@ static const u32 ioctl_nr_to_uvc_bit[] _
 	[UVIO_IOCTL_ADD_SECRET_NR] = BIT_UVC_CMD_ADD_SECRET,
 	[UVIO_IOCTL_LIST_SECRETS_NR] = BIT_UVC_CMD_LIST_SECRETS,
 	[UVIO_IOCTL_LOCK_SECRETS_NR] = BIT_UVC_CMD_LOCK_SECRETS,
-	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_ATTEST,
+	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_SECRET,
 };
 
 static_assert(ARRAY_SIZE(ioctl_nr_to_uvc_bit) == UVIO_IOCTL_NUM_IOCTLS);


