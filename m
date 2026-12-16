Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436771;
	b=X1f87QTCHwhkGYWFJ0pvLu5qCT6DVPutu5f9vxZRMRyX8TyeA9kG/4cIcWIVbn+BYkYn
	 x4hrddDhdaDoCjn0sewHaFQHQQGEwBMSbFe2tAiF7H65simF5pXnC+gXJvRlONns78ndT
	 kHiVdoXd3PCcNZZuZBxO/31B2GlKjCixJGYFCwPhn5uEWYc7hmFIVmlp+ricfBmwIQ8Io
	 kF3sQlCws83IIuACrRormm7H6Ps2r9ei5KQIn8PBEwdx9upScmiWIzbDDFOGCkZMjutEe
	 OOwsaoVXze8ekWQSh/u8z9u1C4ZAxjsYMWJcEuFWTdiuj0Ka3WiwI+jCrEyzdMaWohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uDkr0c3WbLtHNoCurhg2Q0CV3VveF9LV18VW+fbB4AU=;
	b=FvhNcMp/USOavZpUcJyylHc/+DKDm1cYxl+NHSSxQsbIu3SSMaNsxe79RoHnU0Cq550d
	 55MCd2aOG/WaY4o2RrJN/HIjFb/9bjq4878/qDru6hUVipE40jNotDtl3Wjb+bfOXw7H9
	 kdsrelUrp3Xk3QQk530d4kaUVvotfAGIjyElh47AAyaKlIppOIXTBH9hQxIm+lNpzICMC
	 JEewnfd6PrVsx8Hp5E1IbkGmi/fNVgFow9F0/eOKPym7tzSLi2Z0cKiMUOznreDsGDwzY
	 LncbSBY7olFP3iELr8a9eXJeEdhp49CBl/VF3cd1/ICrR2tr/LD/xAS5ARZoJAvTkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wF5neQVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BD9606A31D;
	Wed, 16 Dec 2026 15:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wF5neQVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98EE31F01562;
	Wed, 16 Dec 2026 15:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436771;
	bh=uDkr0c3WbLtHNoCurhg2Q0CV3VveF9LV18VW+fbB4AU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wF5neQVbOOMBlkuNaeFLjBKfuGV77ZlqPy3jJS3sjeL9OzyIoVw/tXuHy7h7I1qij
	 r+HvdKljzRM1DxgycPQXy9ILZTywFNzpp6IqFdWDuveb2TrYc0A9JuybwvFEUE/XjP
	 55wX5BJdiwgsEji7yIvc/N0FvkgUhbzBD/wa1XA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	HyeongJun An <sammiee5311@gmail.com>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 051/986] tee: qcomtee: user: check the parameter count from the supplicant
Date: Wed, 16 Dec 2026 15:38:30 +0100
Message-ID: <20261216145330.799673505@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 0139905f26840..85fd969648410 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -507,6 +507,10 @@ static int qcomtee_cb_params_to_args(struct qcomtee_arg *u,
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



