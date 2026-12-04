Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386657;
	b=gYmJQPm5Rt0pLkQfyl/gAzU7GreoKpqb9gSYVzd+68tRdYntBauMPmn17ryDA/CQ1B3R
	 oYYdkDAJ0vANQqDuCt2DMFNBx4VmfTkTw7L2yTHjqm9Nx/qoiYg6RxAsyDOdpFlI0+AfR
	 WfMI0XO92sprTAVYKbnugMYN/HslSyAyzTneyeeDdvC0pd0/efCUqk+RMFX4DwTRH4vSP
	 nomNmFRN1WW3CR+sTmCeHHy20sVvD7Gq4oHQ1sOby1aWvk6gVpVNYpdWzWg4mMkNR9vea
	 zOJ0QrDfI8Zqe2fATdQaTMAPIL9htGZvJtngKzvvbkIF+dxGwOSHVVoZrgvZ3olEv9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DNHvkqS9KyrWIzJJLEU3On+mOcsv7vkNbVqpDj84H/4=;
	b=FwYVPnWwG8o9PFRZky3n6agIkco4izdvzIQNhNXOsRll0H9gc+ztI+TwCcagyA3Zx7JQ
	 1so6s1oVbwDzd6AWu/MkH+7I9fQ+04qK2Y9W4yGMVRUe3fL81/Mx6AZ5yn8lPdy9oHn+U
	 Y1HYoOZrkXYUiaHtR0QPhHN5rU/Kpw/0NWIqi76UroD5/X17vxSw0SVyKcRM0DjniWFvS
	 /gQqK29jm6YDhZyRj3vsf0e9Kixt+RdrmK+7f41fFCmoVaUbXFvMdt0OBRfxtyPVUULpO
	 tASbKZQvspN7oLs1K7qWd8gqVBV99rU20/sONt2Ta+o265NPtdBrNJihpu0bebsiSeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KYaCTEqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C4D606A322;
	Fri,  4 Dec 2026 12:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KYaCTEqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881661F000CE;
	Fri,  4 Dec 2026 12:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386656;
	bh=DNHvkqS9KyrWIzJJLEU3On+mOcsv7vkNbVqpDj84H/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KYaCTEqIteeOETut9G8HhQ+Wdhl0MGO3Q5xuvciX3Ofb/jUThQlJDtdYeXBS5z3fz
	 vFYecrBWQ7z3kruxw+r4R3McZC9b1r630/BXVJQ7nJhOLO26cjXLod92ngU7x+s+ZS
	 YuLwnwxI8AAMhRzkkYKnKhztPVX8eHAg/AYavSKs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1056/1167] mac802154: llsec: reject secured frames with security level 0
Date: Fri,  4 Dec 2026 19:08:03 +0900
Message-ID: <20261204100729.702550480@linuxfoundation.org>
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

From: Joas Antonio dos Santos <joasantonio108@gmail.com>

commit 3e8c853c959e9637ed66ae1e55e0d3bb97372cc5 upstream.

mac802154_llsec_decrypt() handles every received frame that has the
Security Enabled bit set.  The security level is taken from the
auxiliary security header of the frame and is not required to be
non-zero.  The only check that looks at level 0 rejects the frame only
if level 0 is not allowed by the matching seclevel entry, the entry has
device_override set and the device is not seclevel_exempt:

	if (!(seclevel.sec_levels & BIT(hdr.sec.level)) &&
	    (hdr.sec.level == 0 && seclevel.device_override &&
	     !dev->dev.seclevel_exempt)) {

Otherwise the frame reaches llsec_do_decrypt(), which sends every level
other than IEEE802154_SCF_SECLEVEL_ENC to llsec_do_decrypt_auth().
There ieee802154_sechdr_authtag_len() returns 0 for level 0 and

	req = aead_request_alloc(llsec_tfm_by_len(key, authlen), GFP_ATOMIC);

looks for a transform with an authentication tag size of 0.  The key
only has transforms for tag sizes 4, 8 and 16, so llsec_tfm_by_len()
runs into its BUG().

The frame is not authenticated at that point.  A station in radio range
can crash a node that has llsec enabled if it sends a frame that matches
a configured key entry and a device table entry (source address, key id
mode and key id are sent in the clear and can be observed), uses a frame
type that has a seclevel entry and carries a frame counter that is not
lower than the stored one.  No key material is needed.  The frame
counter of that device is also updated before the BUG() is reached.

A frame with the Security Enabled bit set and security level 0 carries
no protection and cannot be processed by the incoming security
procedure.  Reject it before any key or device state is looked up.  The
transmit side already leaves such frames alone in
mac802154_llsec_encrypt().

Found by LLM-assisted source review.

Fixes: 4c14a2fb5d14 ("mac802154: add llsec decryption method")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261110-llsec-seclevel-none-v1-1-06ef143e467f@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac802154/llsec.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/mac802154/llsec.c
+++ b/net/mac802154/llsec.c
@@ -1019,6 +1019,8 @@ int mac802154_llsec_decrypt(struct mac80
 		return 0;
 	if (hdr.fc.version == 0)
 		return -EINVAL;
+	if (hdr.sec.level == IEEE802154_SCF_SECLEVEL_NONE)
+		return -EINVAL;
 
 	read_lock_bh(&sec->lock);
 	if (!sec->params.enabled) {


