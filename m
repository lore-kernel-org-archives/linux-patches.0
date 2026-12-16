Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433607;
	b=zc3dQ+uxrTjg8ee58I1wnqFyoDg2uuoA28sA0wAq7sSvIBrNDfvpg8KAdbwNNOSRulno
	 SBgEN027RyYeVQRw1ml0zUfMUFsCeLutQzvKrFGvnWhFPWS11TZYIQJtstO0BrzbZdHKp
	 uDwo1VJmWZzbR700hYMRBeMyz9bWNij6AzrLq2MK2V6Pt4MU68LrvEPfLC/ClolgSaO1O
	 6EazFmJB2vHeK+xm+5hvtFHjsSX9TrSqxi2F3Bbc+rrdo6LyEhZT8JI0QNBkI8HT+kROO
	 /h+exzMEeAdpeUlEn8SbW7fGV8hBhhGcmdAyvPd1UB1iUCWZkFPgerBG5H9//mVSIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLElWcEHrQ2YVSJSUaRK0K21M/xGfOrpj8L55HlJxpk=;
	b=UPfHAECKncI/qReHoOFAdoofc/spA8+yhyWRkaxJootbQG+F7FJtO56tuk1R967VyHoU
	 zEY1LGAoMIfMdBUCjvBZgqqxzwsRa4QSFeENEqRhBz4eY+AvNabjjIYeTJepU1wsHiLLX
	 L5rGyvJ6QbgEJIAmfTt/3hfdbrwXrmGEjERfORkNu1N6KFGUk/9k2k20nk2jMjtoNec03
	 svCB6FF2jjAsTuWbnZgd7iYTipwSfbIh8fdVKfTZ4Lw2vjyjwXOgqoRjdNJIPttstTlx7
	 EoLWgJNG/8BOJWU2wS0gTqtt4/fya4aiYR1zqy9ytJdrPhW/x4fzDfH2cEBOjwuAdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kHKWDues;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ABD606A31D;
	Wed, 16 Dec 2026 15:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kHKWDues
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92901F01562;
	Wed, 16 Dec 2026 15:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433607;
	bh=hLElWcEHrQ2YVSJSUaRK0K21M/xGfOrpj8L55HlJxpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kHKWDuesqQ+LS+eLcCo+9kD+oPYM5A2PteSTGBjPMkaHEkXSQjcPVFlULaGZvPSwm
	 yXo7rYL1Nagyj9MAriPgEPnJnvwGExKjBiAaNPYRcO9fNSw908t3z1TlopdR+kwmOY
	 0iW5kovAYZK+tUFQ3iUml+dDs7tm6kGGH4ZvH52o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0265/1124] ublk: validate all parameters for zoned devices
Date: Wed, 16 Dec 2026 15:40:06 +0100
Message-ID: <20261216145349.107455101@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

[ Upstream commit 78c4f290e2637f8039e2124a174a24a341b38b1e ]

ublk_validate_params() returns as soon as zoned parameters are valid,
skipping the subsequent DMA alignment, segment and integrity checks.
SET_PARAMS therefore accepts combinations that it rejects for a
non-zoned device, including integrity parameters without UBLK_F_INTEGRITY.
Invalid parameters may reach disk creation or advertise an integrity
format that the server cannot access.

Continue checking the remaining parameter types after successful zoned
validation. Preserve the zoned validator's errors and the requirement
for zoned devices to supply zoned parameters.

Fixes: e84025d2a9cb ("ublk: add DMA alignment limit")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Link: https://patch.msgid.link/20261115003349683IFDCSTYhPzQtBozUiO8qN@zte.com.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/ublk_drv.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 1124e54d9cb0f..9a9b701e32ccb 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1015,10 +1015,14 @@ static int ublk_validate_params(const struct ublk_device *ub)
 	if (ub->params.types & UBLK_PARAM_TYPE_DEVT)
 		return -EINVAL;
 
-	if (ub->params.types & UBLK_PARAM_TYPE_ZONED)
-		return ublk_dev_param_zoned_validate(ub);
-	else if (ublk_dev_is_zoned(ub))
+	if (ub->params.types & UBLK_PARAM_TYPE_ZONED) {
+		int ret = ublk_dev_param_zoned_validate(ub);
+
+		if (ret)
+			return ret;
+	} else if (ublk_dev_is_zoned(ub)) {
 		return -EINVAL;
+	}
 
 	if (ub->params.types & UBLK_PARAM_TYPE_DMA_ALIGN) {
 		const struct ublk_param_dma_align *p = &ub->params.dma;
-- 
2.53.0



