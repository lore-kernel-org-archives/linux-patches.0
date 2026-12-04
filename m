Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383270;
	b=wEzyeU6HaUAOKZj+ksc1f2Fd/nJnxC0Bxxiwjp3l6zYlMKwGSeE+VLujHJ2LfXuTBnCF
	 wxEGBsg4yfEO2S8RA663bNObNIgAvSasaD2Pj56Q4xZmMPHlPTOyRJqNM7ZcPAFnxt2L2
	 16t4X3nB27d/UNxQhVObghCgYqH0FirHSRV7OyfvzVQKYjMmzwrClmA9dJ4eqxgGcRxyW
	 YoXDf1QoB562R7awwzHvEmrXd3GH7t0G+SUSdHXC6AiwfLkuV1V9++fhdE/OlUFwfpgVH
	 rBLTlXLg38HWUNObnkgs38RjL8h15rnREUdySrsYivn/oo+w/vt4m0elZO+HMrdfwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pqfXu+QBSjnUUi02R8UZD10nWoTvAw2RgUFzV5Dbghg=;
	b=w2EpA5kKq3Z2NOCjmxgLoWxdj/RUJirC79MPn2BKI/53/JisnFyPmS+jDtI66U9434Y3
	 N8wDqvAHfysa2pYXoM+CH8Pa1H1aoybCn4npA2Hn6h6fGcEVirde9TB0W+A01ScRckEXm
	 w68kOUB5okcY14dhXc1m/p1Oxr4vbz5r4Lyacls1EauxgZXpG/94nwfcZb5+VDFMWXRh9
	 VNJzMFVSzspspfkypCA61jerYhV12TUt2mTE39bW+ynUvgUjhAxsOYSVCned/uS09Ilv9
	 LrDGJHZejcKEML9PUekLbCy3fQJLghlQhWtliFC0cU113R9IKbCzjrBXD3APZbnsOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="myq/Jg7Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3B9606A32D;
	Fri,  4 Dec 2026 11:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=myq/Jg7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862F51F000CE;
	Fri,  4 Dec 2026 11:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383270;
	bh=pqfXu+QBSjnUUi02R8UZD10nWoTvAw2RgUFzV5Dbghg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=myq/Jg7YYTDQ9ykhbdgexSTjQqlMGJe50WCd1RY2Cgvi0Yqroa/Q4SfrZUvT9rz9W
	 IFYR0nSHhdakNR7OS1MhexwaXtJ0yeT2sOgnkv1DoZyDG/yBDa95Hk3SqWUk7oNm+k
	 YN4CAsijJmFxPaZuRPOAnJ00R/Wl6+7l+sbVwbMM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 155/555] reset: scmi: Set the device for the reset controller
Date: Fri,  4 Dec 2026 19:03:18 +0900
Message-ID: <20261204100614.158511800@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

[ Upstream commit e3e068a457cebe2e475535685c325d5ca305f44a ]

SCMI reset driver does not set rcdev.dev when registering its reset
controller.

If rcdev.of_node is not available, the reset core tries to obtain
the firmware node from rcdev.dev. However, rcdev.dev is also NULL,
causing a NULL pointer dereference.

Set rcdev.dev to the SCMI device.

Signed-off-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Fixes: c8ae9c2da1cc ("reset: Add support for resets provided by SCMI")
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/reset/reset-scmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/reset-scmi.c b/drivers/reset/reset-scmi.c
index 4335811e0cfaa..0fdf593b09e24 100644
--- a/drivers/reset/reset-scmi.c
+++ b/drivers/reset/reset-scmi.c
@@ -107,6 +107,7 @@ static int scmi_reset_probe(struct scmi_device *sdev)
 
 	data->rcdev.ops = &scmi_reset_ops;
 	data->rcdev.owner = THIS_MODULE;
+	data->rcdev.dev = dev;
 	data->rcdev.of_node = np;
 	data->rcdev.nr_resets = reset_ops->num_domains_get(ph);
 	data->ph = ph;
-- 
2.53.0



