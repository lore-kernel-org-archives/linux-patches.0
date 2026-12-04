Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384349;
	b=qHeZhq1/1hYOZQAxhn7KNrmHpIeez0WHNEvx8EqB2S7HFNIGU4VTWUuJkEuDFd4XuGWj
	 6msskNAITvfbGFbz4q/J7AY+x6SB0aF5HyVWgiQaqXDN1zwjbu6aj3Zi1362ykYrszeyj
	 pEBSZeyhnrWaccxWybya/GeNmyuv5lE40SVBwlxh3BRGlhyfZpMbimDTLvWx1bjwPq9fL
	 PO6uKZaTJThqmKCUhfp1i5cPAAb5W2dd7VLj5uXulqgkorrQxSKkmkGYtgfMmMA10UYAC
	 d2y7jQpjP8FO6qqyMzzdT/69Ej63gJYjxDYkV2reA4MUG4pNrs7q10fjRrc/mWQc03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Np+tArFALgDn920aHrIN7s5b7E/xeTEzqzKOEyKUSBA=;
	b=AqaSP0Ti4yPKm6OCFrSbfVlMJFVcGk+HS5xc77+DuVR5Whb3/pLwwDC+zeYrT5moP4ud
	 Oyc0rpwibpN1iTLnNCDB20tXso91ZbCIJs4zOCTuInna9Mc9lvBl5Hu0nO2JqvAR0tAuu
	 VutNYBlFkxGj1Ho/f7JGOfyWmvW1RT+VNxXYbaEbp8shqqsxHO3GcWyNiYeXuOiY+oYt1
	 hf42OJri3Pg/37iTe1tGkcO/VO+iD6aHlgo981YIiSqneXF6vpl6JUvvBlDi2mjQOlngs
	 NQLBlB6jwlZUEQuZixhikD6gahfT9pC0ANQZsBDxV0xpLw9+hVhOzYHqOVyFmpRZO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CSyLdnTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F27606A322;
	Fri,  4 Dec 2026 11:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CSyLdnTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD401F000C2;
	Fri,  4 Dec 2026 11:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384349;
	bh=Np+tArFALgDn920aHrIN7s5b7E/xeTEzqzKOEyKUSBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CSyLdnTqlSjDzT0NYbEGO7kal9tEkigj/FLGwqaL4iB4oTuaRFH++0veFZ6sZQFpH
	 BWIk+V8hfe0G94YhNlFlrbBJjT64LA3IlzdT93NV8ajPWLoaRPWERqaZfUO0EZ1w8S
	 EMjX8l1cnPbcDqXD/jiCz2gCc9I6aK5ti1hHtMgA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kiran K <kiran.k@intel.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0115/1167] Bluetooth: btintel: Add support for BlazarI
Date: Fri,  4 Dec 2026 18:52:22 +0900
Message-ID: <20261204100705.090067168@linuxfoundation.org>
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

From: Kiran K <kiran.k@intel.com>

[ Upstream commit 87ad06a20f1c8b521070ebe4cb78f68673c14a8c ]

Add support for BlazarI (cnvi) bluetooth core.

Signed-off-by: Kiran K <kiran.k@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 19b4e5701712 ("Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/btintel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 48c956c608043..8286397b96845 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -486,6 +486,7 @@ int btintel_version_info_tlv(struct hci_dev *hdev,
 	case 0x19:	/* Slr-F */
 	case 0x1b:      /* Mgr */
 	case 0x1c:	/* Gale Peak (GaP) */
+	case 0x1e:	/* BlazarI (Bzr) */
 		break;
 	default:
 		bt_dev_err(hdev, "Unsupported Intel hardware variant (0x%x)",
@@ -2666,6 +2667,7 @@ void btintel_set_msft_opcode(struct hci_dev *hdev, u8 hw_variant)
 	case 0x19:
 	case 0x1b:
 	case 0x1c:
+	case 0x1e:
 		hci_set_msft_opcode(hdev, 0xFC1E);
 		break;
 	default:
@@ -2888,6 +2890,7 @@ static int btintel_setup_combined(struct hci_dev *hdev)
 	case 0x19:
 	case 0x1b:
 	case 0x1c:
+	case 0x1e:
 		/* Display version information of TLV type */
 		btintel_version_info_tlv(hdev, &ver_tlv);
 
-- 
2.53.0



