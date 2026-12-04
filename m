Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386156;
	b=RNbe5IdO0yaedRClVhRBoRcXYf0/csLWALRhnlTAINksiwodm2c9wCVbHCKAvl9GU39O
	 z0hnIOHj+qp2HEjlL1SOwaHKp9LQz7/v5FPOS+93EYdHBL/+HSGPP5dWL4Y02GS3nq7C5
	 tAh3NdtAXGuqQ1g5PKjLGtB2SUD75csSWu1Xa67fOztyv/SdLTrDFCPJeFsZnPfrGfL8j
	 IuT7dMo8UkxgjkiB5O4Wmx6vl9hQeWeCGXDnAdfjK2S7ul9YKRhVJCnUE4LJKPvOdtmis
	 fC/L7p62GuIcKJAvJkhRqyoZKSsn/vLQPai/EIFR+IM5OnXVJ6TCNPtvm5kO9THLiJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=psha8W+gBMJAWtjsA7vGFK+CNJ+X/cac7+ZY2NW0dfg=;
	b=qX0JgV93xcfruIYs6KWcXGuQDLGzLvi45dh+9R7KKu1Zohexnj5tZd8am7WOK1jRW66h
	 H091GQxZxaGFET3A6AQ3trR2DB2osfqE7GVtrUZtXku73G8e/M/qaOT1s2AB95qofMX4L
	 57jZqAMLa1KW2h/FAjuRrbRFAqHMNH/H3bYAM3S2Ru21PULQIRRREj0s4JnEfZyJouyi3
	 jHIvFUzKEm/bnAiEdNYyWBr93uQv+4twZwbmX5OGFX5kNtQINy1NM2n4CutUBTih3RL8F
	 cySNuPQ/Ad5UNTBl35GB5ZM/Py83lqOzqcKhx6EWut8UZmbHNM6Jy7T8AFdypKGoFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M3gJJALb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE58606A322;
	Fri,  4 Dec 2026 12:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M3gJJALb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE331F000C2;
	Fri,  4 Dec 2026 12:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386156;
	bh=psha8W+gBMJAWtjsA7vGFK+CNJ+X/cac7+ZY2NW0dfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3gJJALb+b2iHlEdXn1l+CDkc1rFQOITxerntLmOYjdpjxykTSeW+rSSz3JPxJFEQ
	 9gZjfUbvIs4kdYutnU7uMkFpHgHAp2HP6bpHb1Y9KqrTApHpzemk4r7N3wzWQLGqQq
	 Y1zQEur3g5u1fRJ5S6E6LJbC139JUR8iSVKdCbPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Keri <okerixx@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0848/1167] soundwire: qcom: disable the interrupt before gating the clock
Date: Fri,  4 Dec 2026 19:04:35 +0900
Message-ID: <20261204100724.209622584@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Oleg Keri <okerixx@gmail.com>

[ Upstream commit 6c067677192f054bbfa815caf04f536bb8dcdee2 ]

swrm_runtime_suspend() gates hclk straight after the ClockStopNow
broadcast, while the interrupt thread that completed it is still
clearing the status and CLK_STOP_FINISHED is about to fire. Both touch
registers with the clock going away; on x1e80100 and glymur hclk is the
SoundWire clock itself. The next clock-stop exit then fails at random
(bus clash, parity errors, AUTO_ENUM_FAILED) and one side of the
speakers stays detached until reboot.

Disable the interrupt before gating the clock and enable it again once
the clock is back.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Oleg Keri <okerixx@gmail.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Link: https://patch.msgid.link/20261009082639.22662-1-okerixx@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soundwire/qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 093ed8febe16c..6948338696107 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1676,6 +1676,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	}
 
 	clk_prepare_enable(ctrl->hclk);
+	enable_irq(ctrl->irq);
 
 	if (ctrl->clock_stop_not_supported) {
 		reinit_completion(&ctrl->enumeration);
@@ -1759,6 +1760,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 		}
 	}
 
+	disable_irq(ctrl->irq);
 	clk_disable_unprepare(ctrl->hclk);
 
 	usleep_range(300, 305);
-- 
2.53.0



