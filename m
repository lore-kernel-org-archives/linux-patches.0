Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444245;
	b=RCKHIWes9gPPicdKmQ9Kz1NjYCJl8BthRKu/YigV0h7xdTEpltMTHTsK3NawWZKkQ4M0
	 ZXlpu2D7TISQV2sDL1NVMtxHg9Hu3Kh6YGDQkPxkRGD479UlXVdy+tGU72cVjDvnHQ9pl
	 K94TbuJBM2dCmZsW3d+iV/fQ0sLVcqG2JVT31ez8U8kN27DVGIVwae5oOG4XeItUZqnf0
	 ZDCrfJVG9zcKG/k18cUtGtfO87jcfh3Xni+fNL6y0ttQHwd4fZvVaNTssRrd7hMROpaxH
	 zhmudOMbzxHVhUnoNa6i/KiKCW0oGuF3Moehlu801JtbblvYI+XYrfhWqW5K7RBW++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5bimV9w0U6tYBWWdRJPWwhglqkeAeKrKQYmp8+IcZo0=;
	b=gq5cppTRMXoY+RwyIdpr7oxT7/nWVK3ok5ZK+2oOfAlKUhY0pEfiEYw83uwCA5t2Sr5E
	 hwN+VcRqYSmZZyvzR6wwTnNCKjhe4oI/6tB0DrGmPYO9U9Mm+NlA/E9YoFKsRtLaSsItB
	 kYGfJbDzRhPCLy872fjr7y0vxgLLr8oMiDVpX5kWINSC5I7HBR3vtTACGHi2YnpZY+9Mi
	 4cUJi9U5+S4TnGTsrJ22QHfxdCpq/Xp9MimxOxaG7Far0/gnO/DtXRcbHcZGdtrvDt/N8
	 VxYGH4/qDtEFAwBX12dSfOginD9ct4ksp4RbjANrTJx2nbEZ3wG+dKviwk8790gfG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1DeCHFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B84F606A695;
	Wed, 16 Dec 2026 18:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1DeCHFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BA91F00936;
	Wed, 16 Dec 2026 18:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444245;
	bh=5bimV9w0U6tYBWWdRJPWwhglqkeAeKrKQYmp8+IcZo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u1DeCHFp/0LH695KQWpRNol/tvjEYG2XEiKk8Esq5VEy0gNBpkzveyr4862y9HlRM
	 jE5dsP0neWB1zAexZRbdWv4jY49ZNBscb2ehMAl3br1lMcE4KaxP5wFSbxcYqMZly6
	 sQuyniuKXBYPGuYxMGyjwQ9JptahZ5UMWzba36rs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 037/540] wifi: iwlwifi: mvm: validate sta_id in BA window status notif
Date: Wed, 16 Dec 2026 15:44:54 +0100
Message-ID: <20261216145247.229691185@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

commit 6aa77efaea9efea92e3090c35ad348fd759a3cf3 upstream.
BA_WINDOW_STATUS_NOTIFICATION_ID extracts a 5-bit sta_id from the
firmware notification and uses it to index fw_id_to_mac_id[] without
bounds checking. Validate sta_id before array access to prevent
out-of-bounds indexing.

Assisted-by: GitHubCopilot:gpt-5.3-codex
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260714141909.2e97f337f3cb.Ic3f0f404082ccdea13809a3c0b70e0f5417e1037@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
[ adapted to 6.1.y: use IWL_ERR_LIMIT without IWL_FW_CHECK ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index eee98cebbb46a..cccbb63962181 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -1057,6 +1057,12 @@ void iwl_mvm_window_status_notif(struct iwl_mvm *mvm,
 		/* get the station */
 		sta_id = (ratid & BA_WINDOW_STATUS_STA_ID_MSK)
 			 >> BA_WINDOW_STATUS_STA_ID_POS;
+		if (unlikely(sta_id >= mvm->fw->ucode_capa.num_stations)) {
+			IWL_ERR_LIMIT(mvm,
+				      "Invalid sta id (%d) in BA window status notification\n",
+				      sta_id);
+			continue;
+		}
 		sta = rcu_dereference(mvm->fw_id_to_mac_id[sta_id]);
 		if (IS_ERR_OR_NULL(sta))
 			continue;
-- 
2.53.0



