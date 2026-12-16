Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432903;
	b=3ygyBDgrqWBmzYmzUI+iRn9O6YPlbwPL5OOCiIGrYX39XPeTWhbV4GWIPtOXss+2c6k3
	 fqoTcSPxWH7OlsfHHOavsALpW11WdreoFHkbBwLXnsGLqVoillW7xztIpF30lemLWX2B+
	 ig6Ce4CRrafLknrTvfEEVaGqJ5ElyDgAtpQJBpWSTCUDHoBbcR6zmUeZRE4wItEwIbQHy
	 Gi/QqwVEdjQmZZdAqGu+2FvaS9XFXu0SHycaMpKoCaIFphyBj629HBhdkt/WGvt9A9XVN
	 C4z1TOAwcaapMOUGHqR1lHYuZRks2T2ti98+0v0GnKKAsOyJxsDb8XdGsqaSAzFxwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LiAmZ3usLWdra3/9M7scgKzskSMFjobQEaBFPmE9VSA=;
	b=XV6WCHq0uy6Wz15hJXTnOXpBN4yUFJTzow17TAcc4nyNMZoxJYPUx8+/71MsZSXlbM3K
	 ddr+EBm3lUhdVYEpcaprliplwPvtwAQYhBtbMqYHc3OEw+8Z2PjXnBhlO5AhLMsmRiGuS
	 mUfNbp5qtIx2DVNCbkKjwjl/6BFrmVrvtto73ZND25daUJ+b8cVmaqDwNAB12SoaioFEQ
	 3I/dLK5iIfLqdL8AnXDg7kYsvGpE0pcgU2dOhXOv4IKm8cmMd3XvzAHF40X7sOsn2fi5b
	 i8CdBLVh+ng4zEIhzebQpatS81sgE66J00EyZbkGypuyptrw/GG9CB9ClrYkU1a+zcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OWGFXyTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C97C606A320;
	Wed, 16 Dec 2026 14:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OWGFXyTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DDF1F01562;
	Wed, 16 Dec 2026 14:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432903;
	bh=LiAmZ3usLWdra3/9M7scgKzskSMFjobQEaBFPmE9VSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OWGFXyTc0GiY/LvT6EWSDwJD0M5KiK0VBCaoQbnNaP/rkpXP3RzbaE/IxBV6FkV1+
	 ckKGIiPiFvm05H01nW8XLbUxwUKuqyTFL0S2qK3oMLN5DiTexlQ7F4k2G9Tbs6qwW5
	 9J50BmAgohPJaQjXWz1muE+EAc5n7vZ9obuPc6tE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	HyeongJun An <sammiee5311@gmail.com>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0015/1124] tee: qcomtee: user: check the parameter count from the supplicant
Date: Wed, 16 Dec 2026 15:35:56 +0100
Message-ID: <20261216145343.094011603@linuxfoundation.org>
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

From: HyeongJun An <sammiee5311@gmail.com>

[ Upstream commit 5f1bad1c10cbd008a6b2042cc4cb486f6b2e29e2 ]

The qcomtee_cb_params_to_args() walks the argument array QTEE asked for and
indexes the parameter array the supplicant supplied, but it never looks at
num_params. A supplicant that answers TEE_IOC_SUPPL_SEND with fewer
parameters than the request needs makes that walk read past the end of the
allocation.

To fix this, reject a response that is too short, the way ureq_select()
already does for the receive direction.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/qcomtee/user_obj.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index a06eb94e0bae4..ff424fc364b54 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -506,6 +506,10 @@ static int qcomtee_cb_params_to_args(struct qcomtee_arg *u,
 {
 	int i;
 
+	/* Supplicant can not send fewer parameters than requested. */
+	if (num_params < qcomtee_args_len(u))
+		return -EINVAL;
+
 	qcomtee_arg_for_each(i, u) {
 		switch (u[i].type) {
 		case QCOMTEE_ARG_TYPE_IB:
-- 
2.53.0



