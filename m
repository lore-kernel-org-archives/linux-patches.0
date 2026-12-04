Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386737;
	b=yJr0QuGT8/bPgo2qf2yE02QIuOPjk6gZRSOLvFxM9lO2SYwotaoXzbIjBBeZXxUTNBa9
	 1swdGjvweIWGoCXQZ8B2xwP+UAfMca6cIBMakJgobW5s1p7DuRlYd+B9x92njZcuWzN/y
	 DhmQcbLaUv7XwH6mG7asK2nj/u+g+3xpvhGbQdtn56ZtH23bDDmnXfplwonJ5RzCG2pCn
	 klFDcxgrKH+g84D5cB0hVyEx3txjDLiEk+Zq3+fgDeuTXHBXjl223jwd6t58l9g33U3I1
	 4JSByHZLee61Qs9WoyhqVQJGkGziRTaT+aoq0QJZVAwIeTob8RUXi/AsUuZLWdDaYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thhUiOQcZaFqmN35Hnp3JXP2FHgPIjhd6dnZGh4l4Vg=;
	b=33vtmGjGg0XkfCSqySFqNbKzmddSj8IqCP65st37zEPmllEOOKeJQDjaAXC4MKaN5HyH
	 UEs90+A+/0KEocp4tfs9jF/HoFxgh3X2YwHhrb7bj6fnYR+5zMJ0i8QkFyaH38RMvMq8S
	 UKm54nUnTMU6DrO8h+4w1jfDP5FJKUypcfWtDoNVeUPBqr8raNjGR8LP8OnJdJcRU5EwU
	 cF+mL2ChXtwjJhzWo2CX0HEY0nHSPnsSshK41WYN5fU5anqY3iNIh1DwDXTK+yjC+F/Pg
	 n0JUWzcLAVim1fabPtGlEbF/fvnDg8q7pKzCsTD1ECtWs9ztdTklTGzvtoBGdaE98kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsUV4X2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDA8606A32C;
	Fri,  4 Dec 2026 12:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsUV4X2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF7C1F000C2;
	Fri,  4 Dec 2026 12:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386737;
	bh=thhUiOQcZaFqmN35Hnp3JXP2FHgPIjhd6dnZGh4l4Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zsUV4X2oJRkiSrzfmENCPWGJmCUDgbXDQkHO3bF1sUQrQQR2AH/UogrnN/fX+2gEc
	 bOxCBraK5cZl7DHAEKxN3VM60llVbgycdArXzJdXoNrMMRveVboskVUcBG5bUN18c4
	 g1IUdOsC8auVEm8oWPGrMRheNR28ebpffyl0kqEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Alexander Shiyan <eagle.alexander923@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 1092/1167] spi: Fix runtime PM imbalance on pump transfer message error
Date: Fri,  4 Dec 2026 19:08:39 +0900
Message-ID: <20261204100730.633818995@linuxfoundation.org>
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

From: Sebastian Reichel <sebastian.reichel@collabora.com>

commit bb5caf7a2e0b2dae8e8905d32fc376703eabcfc4 upstream.

The current SPI message pumping code may drop the runtime PM twice when
an SPI message cannot be sent:

spi_master spi2: noqueue transfer failed
rockchip-spi feb20000.spi: Runtime PM usage count underflow!

Fix the problem by always keeping the runtime PM count increased when
exiting __spi_pump_transfer_message(), as the caller handles decreasing
it.

Note, that the function already keeps the RPM usage counter increased
for the error paths following after the prepare_transfer_hardware step.

Cc: stable@vger.kernel.org
Fixes: bef4a48f4ef7 ("spi: Fix null dereference on suspend")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Tested-by: Alexander Shiyan <eagle.alexander923@gmail.com>
Link: https://patch.msgid.link/20261110-spi-runtime-pm-fix-v1-1-8601ebb2f6a8@collabora.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi.c |    4 ----
 1 file changed, 4 deletions(-)

--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -1636,7 +1636,6 @@ static int __spi_pump_transfer_message(s
 	if (!was_busy && ctlr->auto_runtime_pm) {
 		ret = pm_runtime_get_sync(ctlr->dev.parent);
 		if (ret < 0) {
-			pm_runtime_put_noidle(ctlr->dev.parent);
 			dev_err(&ctlr->dev, "Failed to power device: %d\n",
 				ret);
 
@@ -1657,9 +1656,6 @@ static int __spi_pump_transfer_message(s
 				"failed to prepare transfer hardware: %d\n",
 				ret);
 
-			if (ctlr->auto_runtime_pm)
-				pm_runtime_put(ctlr->dev.parent);
-
 			msg->status = ret;
 			spi_finalize_current_message(ctlr);
 


