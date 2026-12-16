Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438739;
	b=eobZ8LtyBIPjoeVaxsJpKYH0jbzJsWdbwLDfek3530rl8f42gwh7UKumzUmUH/rIZ9FT
	 nkRqtG5s5kLKtlgpaALo2NqCWw2wFAjKyJwzY5yfAGjCKl4vntM2AxG7s7sKTRfmcbeBP
	 zGxRAOtqIx2bWMXV/Dk+JvFTBc4jWsEaNGBJJQzX8743wev7wnjvzQkEU63Aze5qYaz9Z
	 JLNaQxInEUWx8tsGlwBtxcX2TWQxfMhyr8vkka55dfwPy35IEgwZl8WD5jBjhD6mPHE8B
	 9DRRn/zc0/kH35EV6YRkeu9sGWpT5u9fOgJzLtb71fKzS5qpq4BBIchEz0sKWQ0Crig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scCDNpjMMnLXQqxwsyQsh7bjmrtJQYo9H2AyZq+CXhM=;
	b=RAOL58DKTr+lsDGylXoYM4FcNqk+wHDBIq7TJwG8J2Hy4JqWu/ZBziL8EcZlkITcwyKK
	 4OshH+aO9dp1vI2RveByv0r2O5RKYhDrY7pOyDoR3Xo2Vfheevzo8pE8WnSYW5ZoBZxYT
	 0DXzLPOjRsQidkekLYKkEog7NWowSEVUHU49dZwRGZSS1vmbehHO5IZ7HCSgIS7oT5v1n
	 sriVzLVVJMlArRLsJn+av909ACV8N5ryk/M9ZtjOz2kHs0JeZZLsyWLzseKjr4XrsA27G
	 ny2eTkvfeln11mdizbjIfcWyWpv6nY9M1GrAebXhpEUn3IdtlyhMYWV0YEcBl1kJQDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BsLt3B7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CC5606A31D;
	Wed, 16 Dec 2026 16:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BsLt3B7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043C91F01562;
	Wed, 16 Dec 2026 16:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438739;
	bh=scCDNpjMMnLXQqxwsyQsh7bjmrtJQYo9H2AyZq+CXhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BsLt3B7wySiQQfSd5j1SU4zqPKZiGmHeK1Ti1Y6jxKTQWKlzULZfQ0kCpEezHuxGp
	 AUvdHp82tUJvMhVop7OdJc7TsgwjrK3C8tgspT7iawJUoZFJFDP9z4sH814EF77tjW
	 EZKQLwXm8ScLyMBXM19UQW0gOQjEvqY9rQ6xdIi4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [PATCH 6.18 450/986] wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices
Date: Wed, 16 Dec 2026 15:45:09 +0100
Message-ID: <20261216145339.881484977@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


