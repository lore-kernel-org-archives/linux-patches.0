Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381805;
	b=e+dpgicB88Z4a6UD5ZdipCpxKY0e2VhAmEiCGrRqZrp/nnSg8z6ykdzSGo4feUR1eqYD
	 i+3Obs7TZAe6Y5d3g0v4Svc6JqjWZwv8ik0CfUFpweoT7uPL7PTXjNAJVa7Y+TqD4IBvg
	 v7+wD6KEI2hORYcz2AWvgCAd81+B48ZpN9m0hTsNedztrBkgky7c5H1vOfuyiy1lEimWx
	 DtdWkcp+0jnhxURUbuUF1kVMpIR8aj9QvHUCdB8S9tGNqp1SCWm6Tc1AXi28onlFjKPeb
	 ApdL3alSLm3uqhpcMpcqy0S+g4EBPwzVwi86q5GQw9Vze1+LYFs9e8idOTtAx+GO4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8JVNRAWYdBgOeZpEmY0FxEBkvD57dqrtqg5LztENzQ=;
	b=kQwfIIX8UiiObR+pB7zclBratgI/tpoAHnR/olnBoR0PGDcl2E08YVj+yqPDI7hY7aei
	 HpI4wKbz8sgvhvlPn2qgjMixkrgx1MHatC2GCvlz8k2hI1TYSSA1/QMSbaKmE6alzIZNs
	 4FWwG2HCdtbGSYuifUVCBX20pgA4DrvBrcUFnOlDF3aZ8jUSsifgTJZ2qTmN/xlkItmfr
	 btq7Pngc1AY2pTj5POhtLVPtvP0tu4WJjkVvGq4tdPZQJu7JmEYJopAKV06vFv7a25uPV
	 +Nvej+Y/1VAB+406IrKYTVmw5RVtswhogRO0KgG5y3ypomW2sSkjXkcxDyHbPVFqfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLCkL4vc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B50D606A680;
	Fri,  4 Dec 2026 10:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLCkL4vc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CC51F000CE;
	Fri,  4 Dec 2026 10:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381805;
	bh=D8JVNRAWYdBgOeZpEmY0FxEBkvD57dqrtqg5LztENzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLCkL4vcRg4AtzdXrOH0WdpVtlZ7n66kXtnP3JW4ft3ajnP24oLgfTziUg9ReuDSr
	 GBA0IEslHrZDyrHQeDW3u+0VMvBsgwFfzHbsY5unjHCsUxF9Ju+OOV6zJQZ5Gk/yGF
	 lzgVBIehrVdnJjM9KE+c6dgGMM9Tf2fxSAH3oCjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	Chris Bainbridge <chris.bainbridge@gmail.com>
Subject: [PATCH 6.18 144/703] wifi: iwlwifi: mvm: correctly check the API version
Date: Fri,  4 Dec 2026 19:00:43 +0900
Message-ID: <20261204100631.720984677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 3e7c620821069..0208fdb3b75ff 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1412,15 +1412,13 @@ iwl_op_mode_mvm_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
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



