Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434947;
	b=UE2pNfShUmxv0gODvqY1TkHlUEJOZ7h7kjLEq/UkVP0bDhmDbkOwkcD4zenV0tv1/cD5
	 BgH1VSdrpkzqLvRJD68hznswUNkYXuRdnzw+c8zxfrFitX3Qb+9VKVaMbyRC6nfeiL6FI
	 IKkzR5L4CDQ+AilWoKMUHars3koK9PZIqZ49fSUtki9x+e/BqZMvNYW6uuBYXWkvjPnGV
	 Is3qvvz+6b+QcjZTJ+D8eyBi6cC3G2r4TGG9GftQBLAYH/5xLqt85KQsYqcIX0An1ut/e
	 hqzHW0w2ePI50Oa0S7lNlBEHbuDBjLeVA/4qA2DlmBu9dGIQ5d+2b4IkbL9yeE50fRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jom3mHKfQm1Q/BKDfq7QwM5rIOr82BDC2WJ7LyM4tpA=;
	b=Y71LOqFKYqGmJfTjbqDY0C3xxcR/zw9AgkqBdoMzMol5SByK9Bnwqye4Dsbb5e8KWSOu
	 e9hR9diOcPdG1v99OEvyAd4pQdfdHW8FP3arlQTA5g3cC+gmIojeaHGEckWuSAQLWPWQp
	 sOmgm7ZCBPjlkPxCn0DyhhfJQXH5n6yPmnJXAA9z0UH8Snkcd6yVbmOES/Ri00zMRdU7n
	 T7ABDTo5oc9gz4C//ub3I/mD2b4SWLf89YF5X1VkSllyxYjrvKTaBz8gBdhVVg54/ILlE
	 mdip5zvdhpjqShCv5ACMLINVVVKyuiJRD5PVLUY2V8lcahk0Pn1l8jq/XyIzFSegThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjx7sT6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE33606A31D;
	Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjx7sT6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F64C1F00936;
	Wed, 16 Dec 2026 15:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434947;
	bh=Jom3mHKfQm1Q/BKDfq7QwM5rIOr82BDC2WJ7LyM4tpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjx7sT6rlu0S5WZcxDWr45au4xN/sVnc+PPm6mucJBSODYJ8ccBVkYkyVm0+fc1gh
	 RuyIEAMCw+LJcf9BQG9x2J3rpqNUWwdgUNa18dgw08qG99DwMhQ9R1ukCRfgsK/fHs
	 4ryIzF1dTC396pKKqP9nCmf+oT0riw1tvbXFWabI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [PATCH 7.3 0524/1124] wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices
Date: Wed, 16 Dec 2026 15:44:25 +0100
Message-ID: <20261216145355.607607837@linuxfoundation.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

commit f77034f1f5b11fa4b2312d21668655fc8bb54145 upstream.

iwl_mvm_rx_rx_mpdu() and iwl_mvm_rx_handle_tcm() parse the rate_n_flags
they get from struct iwl_rx_phy_info, which is in the version 1 format.
There, the number of spatial streams minus one is encoded in bits 4-5,
i.e. RATE_VHT_MCS_NSS_MSK, but both of them used RATE_MCS_NSS_MSK.

This used to work by accident: RATE_MCS_NSS_MSK was BIT(4), which
overlaps the low bit of the version 1 field, and that is enough for our
2x2 devices. Since the version 3 rate format was introduced,
RATE_MCS_NSS_MSK is BIT(5), which is always 0 in a version 1 rate, so
every received VHT frame is now reported as single stream.

On an 8260 this shows up as half the actual rate being reported:

	rx bitrate: 390.0 MBit/s VHT-MCS 8 80MHz short GI VHT-NSS 1

instead of 780.0 MBit/s with VHT-NSS 2.

Devices using the multi-queue RX path are not affected, they convert the
rate to the version 3 format before parsing it.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221685
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260930122439.67a780de1fc6.Ia9429e120ea269c781a36d5fa2fe601c7deb1a39@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -257,7 +257,7 @@ static void iwl_mvm_rx_handle_tcm(struct
 				ARRAY_SIZE(thresh_tpt)))
 			return;
 		thr = thresh_tpt[rate_n_flags & RATE_VHT_MCS_RATE_CODE_MSK];
-		thr *= 1 + FIELD_GET(RATE_MCS_NSS_MSK, rate_n_flags);
+		thr *= 1 + FIELD_GET(RATE_VHT_MCS_NSS_MSK, rate_n_flags);
 	}
 
 	thr <<= ((rate_n_flags & RATE_MCS_CHAN_WIDTH_MSK_V1) >>
@@ -502,7 +502,7 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *
 		u8 stbc = (rate_n_flags & RATE_MCS_STBC_MSK) >>
 				RATE_MCS_STBC_POS;
 		rx_status->nss =
-			FIELD_GET(RATE_MCS_NSS_MSK, rate_n_flags) + 1;
+			FIELD_GET(RATE_VHT_MCS_NSS_MSK, rate_n_flags) + 1;
 		rx_status->rate_idx = rate_n_flags & RATE_VHT_MCS_RATE_CODE_MSK;
 		rx_status->encoding = RX_ENC_VHT;
 		rx_status->enc_flags |= stbc << RX_ENC_FLAG_STBC_SHIFT;


