Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380009;
	b=LoE7fL4B6LZ4fJpZe6TVyq5ypnACsunvfo8BuvUDWRdgAyTVrGj3nhHUEI0h1Q1iRpMO
	 Aopzclz8ZKhaW7DhhkPcLJJMxN36OL0KgIf9x3nSse+PV2cegtuqqQ6ii3amPAnvYFK5N
	 71/pS0wfMS3ba6OFnYRmUbH2fofhXiBW4Rk1at8DOsv0d9W9EWBYJyh98ByrckxjkcuIm
	 glHvvu64VORiuSXfebi5hTMW4VOZM/d4tjlQEHqAdANICldUGzP1lT/DTB67/oAaT1DeJ
	 UfJdccMYhoaheDPtV2VkFSSkLRi1CaoUVBREHaw2V9XzNtjvsLCS8xLR9eY2f0VwcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUHGYtLhdP6KYRZhJR81rUm2RjHdKzp98kkf4jI2rCc=;
	b=VLYBsP6bK/AvhIzXn+wWTsZvrl97qH8DbyGeyAvjoD6YpFNrramJN4Pznu2SK+nCcENU
	 MaY08dtd+vKBOEZV9OniLFVdqxf7jhH0/seBTvMSGjDt0JDhQSAV32LQVNebxPwtNLn7w
	 2ydquGfTUzsv00j7JD8ZMK054UmFh7xBhtfOetE2rEhP04RnVkGRWlfGGIlOOn1cFFQpv
	 xjPnlDCJ1cC0JiL7z/CDuP+Vn5gq6n4gyPkUL0/fx7DgHPINTSgE12zDhI+Pwlcmn8u2K
	 mHlckQ8FVBqpr/GgNDj+raGy4FLjqeYJYeUX2VbIKpEw97r64rWtdzXoKbycOwCc+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=guLB4e9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F26606A322;
	Fri,  4 Dec 2026 10:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=guLB4e9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1EC1F000C2;
	Fri,  4 Dec 2026 10:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380009;
	bh=rUHGYtLhdP6KYRZhJR81rUm2RjHdKzp98kkf4jI2rCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=guLB4e9zUROSjpjjzi9sKnlnQGV6UBgf0aK3hiYCgvT62ZfaKYXB0tZUCA7zflZNl
	 ye6cOefxjr+ZE/Sq2F0aNuaDgOFXBWmnq/+z33QMFtCWyyv9p5a+7GzCiYrD6dhrvA
	 dw0lYB0IG1zfXZofVC+zaF2X/PSPwobRxS+3lV6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	Chris Bainbridge <chris.bainbridge@gmail.com>
Subject: [PATCH 7.3 087/742] wifi: iwlwifi: mvm: correctly check the API version
Date: Fri,  4 Dec 2026 18:59:11 +0900
Message-ID: <20261204100637.421939206@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Miri Korenblit <miriam.rachel.korenblit@intel.com>

[ Upstream commit 06cfbf21b33772266a03a580182b74233f41f2b2 ]

The check for the firmware version for the reset handshake
was wrong. mvm->fw->ucode_ver is the major number itself.
No need to mask it with IWL_UCODE_MAJOR.

We could look at the major number from IWL_UCODE_TLV_FW_VERSION
but we don't remember that number and looking at fw->ucode_ver
is good enough.

Fixes: 0eaa1f245ac0 ("wifi: iwlwifi: mvm: don't support the reset handshake for old firmwares")
Reported-and-tested-by: Chris Bainbridge <chris.bainbridge@gmail.com>
Link: https://lore.kernel.org/linux-wireless/amzVtgQb2p-_nShU@debian.local/
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20261114193144.ab54bc9717fc.I8cda260e2ef7aedd790915a17cb6832010f82aa4@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index 1dd27292af9b8..c59644f258e13 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1413,15 +1413,13 @@ iwl_op_mode_mvm_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 		 sizeof(mvm->hw->wiphy->fw_version),
 		 "%.31s", fw->fw_version);
 
-	trans->conf.fw_reset_handshake =
-		fw_has_capa(&mvm->fw->ucode_capa,
-			    IWL_UCODE_TLV_CAPA_FW_RESET_HANDSHAKE);
-
-	/* Those firmware versions claim to support the fw_reset_handshake
+	/* Some firmware versions claim to support the fw_reset_handshake
 	 * but they are buggy.
 	 */
-	if (IWL_UCODE_MAJOR(mvm->fw->ucode_ver) <= 77)
-		trans->conf.fw_reset_handshake = false;
+	trans->conf.fw_reset_handshake =
+		fw_has_capa(&mvm->fw->ucode_capa,
+			    IWL_UCODE_TLV_CAPA_FW_RESET_HANDSHAKE) &&
+		mvm->fw->ucode_ver > 77;
 
 	trans->conf.queue_alloc_cmd_ver =
 		iwl_fw_lookup_cmd_ver(mvm->fw,
-- 
2.53.0



