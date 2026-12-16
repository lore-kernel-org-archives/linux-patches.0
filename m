Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436612;
	b=VWk84lcWucksLU1n+/4G+jZUh0NSn8Nk1rxU7J4dqW5YUVUsuWoc2XNxczqnh4bYd8g1
	 +HzAj+HDMdRFzLHcf6NRe4CXUVoTtYPCuMi4ZZ3AA+dXE+dMmwjA9Yu3XqIya1ebByjO1
	 FPbTqPavEnH0Xq5DkqnKAITv2lip4CW5ZBBXQIFfzWmOL6uyjzB4jqNefGIArjI0rRcEq
	 tL+E37IeQ4KrpFXeRj1sfRuRONOIA7Y2yEUSotsj08YvzPvQhWwJkZzzVPMh+MrJVNxby
	 6hYYX40Q71RBeonpzrjOruDavkp+DoCKhM7M/2uzmwC8RwLeKWC6jSxM9Tt1iCAjolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3iMpRKxiVsJm6Io3mUBtB3wdD4an2x3AVvFptk6P1k=;
	b=VXGJ+GfoUaEI8WNiwtw2a+tJNV3E7477IUX7f1ON7Cm+40FIC3gG+tR8gblaNUg2RjKe
	 toL84X+De9VYs3KMwwuVkJqmZbw7lfIQ93PqRiJNqHOCUcA+mZVr9DRnLLDoZNwS6SltY
	 KnEtQOcn1XU5F/w81TiWdFhyfRQY/0kXQ51cK1roz5aOGgErTQjXdKp24o0dD0BbR6OkU
	 +s5Jmrb3eoWV4Lg29qHrwXPD2lhy4bauJ8FRKFAwVzpuZtMMwdyZFEXGgQqnZMabJM+6p
	 NG1pc4IePl3rUr4SRlGfJzOMkqcoRhSQQHTw3tEy5Tc5PDprb8iDW/d2uGIMOyANuOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vB9LH5yK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A64606A322;
	Wed, 16 Dec 2026 15:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vB9LH5yK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE051F01562;
	Wed, 16 Dec 2026 15:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436612;
	bh=E3iMpRKxiVsJm6Io3mUBtB3wdD4an2x3AVvFptk6P1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vB9LH5yKB55E0aGldL0LmiKFLowjEzejGluwUPAk6Nin6ASkAHtIMefa05TfZJDQw
	 vYTuBHR9aErkyaFlRLPa+6SkmIK0/qtmwYEf3hdFo3nN413kY/dzUWy1PW6IFQVa0G
	 0VpTXOqKumx2wX7c/J/M/aSafzC0v45MkNKYg5BI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Gabriel Almada <gabriel.lmd@gmail.com>
Subject: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode
Date: Wed, 16 Dec 2026 15:54:20 +0100
Message-ID: <20261216145410.906987165@linuxfoundation.org>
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

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

commit 086eac130a946610892d4219b04f8efa9ef28727 upstream.

X1P42100 (Purwa) and X1E80100 (Hamoa) shares the same PDC and windows
firmware sets the PDC to secondary mode for X1P42100 too. Add support
to reset the PDC to pass through mode using qcom_scm_io_writel() similar
to X1E80100.

Make sure x1e_quirk to workaround a hardware bug is set only for X1E80100
as X1P42100 have this fixed in silicon.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260806-purwa-pdc-v4-2-62467f4b4ddc@oss.qualcomm.com
Cc: Gabriel Almada <gabriel.lmd@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/irqchip/qcom-pdc.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/irqchip/qcom-pdc.c
+++ b/drivers/irqchip/qcom-pdc.c
@@ -715,7 +715,10 @@ static int qcom_pdc_probe(struct platfor
 		}
 
 		pdc->x1e_quirk = true;
+	}
 
+	if (of_device_is_compatible(node, "qcom,x1e80100-pdc") ||
+	    of_device_is_compatible(node, "qcom,x1p42100-pdc")) {
 		if (!qcom_scm_is_available())
 			return -EPROBE_DEFER;
 


