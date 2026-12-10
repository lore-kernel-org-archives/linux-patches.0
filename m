Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910088;
	b=YccrARaodvUn1LsGvLLjYDHDZ/ipzhBMYWPluXkmEBESXMnRzoIsUcK7Ru/CVRFwRtAk
	 YdkIeTxg4+0uCYnOnDovgzvYL5AW32j8LtKxF7dM3Lo0Ei0k7X2zc8HEKz6nggdc+OwoH
	 C8flyRwco3MHmLiONW3RmutzHLwHNkvD63GnY2YlDzKw2uWyuDJeSDBCG8ga/Z8JoLrr8
	 Nw/tb+CER6H01aH+kcipecsOeqpEC5YjmuR9LfKbXXnNoHMZ3nB8X5RnhGdh2otVGHwUN
	 kbxWLRHSUthHW3BGOnI266eh+/SIjX3vZbjCTOm9gP1qapvx/kGKjgXfxz5t0tg3lkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SV/mcSRcdHIeKZz5ph1T+jvF6AhvEesu4apml+gwISU=;
	b=cMaYNTxJCYvBrOIjwMpE5rrqLf0Feyfcv/GdkT3dtNxAnS5wPweQkDg47Z3WwqiRaIFm
	 s2fcrEDBcjyBh8LrGPKFbCnddcEeUjApZZb1bQ2hRau9O3rV3Q3P7NBf1RZu8g8kXcO6M
	 VfIAC1cOaLiH/ZE6A6mQBOaIhMxj5POu6ro781VDo1ZP69uDALtrOjbBzSJhvKKKVmYbX
	 LHiVf+8ANQlqdt/K7GXnzSnGwvLa6YF03rb6W3SZ8wGs4MrW//FSUBil+kEBSaoEWXTfa
	 jSUvYDdCLQH2sVng3csLpiZhNeKrej2GyC8Z8SDhXjItvhMbeHuaA/D8S7nLBh4wI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FdKpN98p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E8B606A32D;
	Thu, 10 Dec 2026 13:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FdKpN98p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477C41F00A07;
	Thu, 10 Dec 2026 13:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910087;
	bh=SV/mcSRcdHIeKZz5ph1T+jvF6AhvEesu4apml+gwISU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FdKpN98p/hMKh0H++BOVIfS7JxS4AsvydAJ1DHKzBpdUon+vJD/Amy2vfpoRvG1qf
	 cZ/ZJtLLfh02/xsffUmlIFRdpf5cIloh1BP3J0cqFlRCaJolMSf3oR0IzMwx3uGlfg
	 ytfHjwvPkUfcfDadx0wnZnhj+Icq+0woCcYAR21A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 001/443] nvme: reject invalid reconnect_delay sysfs values
Date: Thu, 10 Dec 2026 14:33:24 +0100
Message-ID: <20261210134019.870708513@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f92fe8dea19c743eb9e4d998ae0384344dd40091 upstream.

nvme_ctrl_reconnect_delay_store() stores whatever kstrtou32() accepted
into opts->reconnect_delay without validating it.  The nvme-fabrics
option parser refuses reconnect_delay values that are zero or negative,
and the rest of the driver relies on that: nvme_ctrl_loss_tmo_store()
computes

	opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
					    opts->reconnect_delay);

Writing 0 to reconnect_delay and then a positive value to ctrl_loss_tmo
therefore divides by zero in the kernel.  In addition, a value larger
than INT_MAX is truncated to a negative int in the assignment and
silently bypasses the checks done by the fabrics parser.

Reject zero and values that do not fit into the signed int field.

This is a backport to 6.1.y, where the attribute is still defined in
drivers/nvme/host/core.c and drivers/nvme/host/sysfs.c does not exist.
The validation is unchanged.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7b..2188472be3ac2 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -3785,6 +3785,9 @@ static ssize_t nvme_ctrl_reconnect_delay_store(struct device *dev,
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }
-- 
2.53.0



