Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435565;
	b=S0amp0HTfSNaHSS/ByVfdd+vRoq9I1DbJPSJJXi075THQ/jA9RgtWbxFvhIu2Sjsv5IZ
	 pDqlMbBdgD6ecp2NtJuhBQlPJcyj4Dlmt5jeK4LPnB4VP3y8wm4SkyTKkzHfpi4MOYx4C
	 paKU9u9KU+3CXYv6brYYHZHGIAFHgHy0NZ5xf/2C9fsFbU8/SAIFivSvEnZwlP29ZnDX+
	 wl4+7xnjxkgLR4Xc0M9DkVg7pFcIOWj0gF0cuuKVAACkctXfbh3j1Rhc+ANb19y/Msu3P
	 ZH2ti4w7vm4fN1UrKi5/0W/jKQ849cwZ8pyOa595XKroZGvqD6HF2TptAkNicOAt82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9etdLVmQOO1dMmwI2HSN0F2iYuxOSZjkQx51ohzIaTs=;
	b=u53Z0OP4y8owWQoOJ0m0cMDviBWG88T5VP8uZih2Fg7i3JHCcFT/wDQNlngGMBcwqib9
	 r52lUZs2/GEJvp0ehJxzQa5uyW0uE4dP9rKRMvGbcN4D5NLKNeLoVjL7SlZAwqbHn13MU
	 EQ+QDdTa672v6Gh76oL71T782ReT8nh8bq3OpSyhOqBzMyH90EqlCybJJqlmI2GVPuCNG
	 nv4xH11HOpA9M+aA4y5XvJdnP2ZVEz0oa5o1Hxk1NzMhEngZTqFVkGIRfR0ycOs2RXnim
	 +5DgVyug3zaHLu8FMoTF3cCGzKDHQHLXojEjkxw4bNzJ8usPQ/TiqfBW8tmmiMRQPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lbj/uwsk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703FE606A31D;
	Wed, 16 Dec 2026 15:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lbj/uwsk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F3C1F01565;
	Wed, 16 Dec 2026 15:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435565;
	bh=9etdLVmQOO1dMmwI2HSN0F2iYuxOSZjkQx51ohzIaTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbj/uwskOAf9vHRDTR0RAKP0YhboJP4j1jSvYmT8O3cZ/96hfLPjeArtlJMfACS5s
	 NwdOGnlviy7MkjDupFxuCgQY6DxY61wj/293KB2F94QkmxCIsH72LBSJJM86hOhGFU
	 D4TOMF+vS+i0HR9xM6TvkNiWLrHiCcDgqmLZVuX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Joonhoe Kim <26rote@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 7.3 0746/1124] usb: typec: ucsi: Leave the mux to the altmode driver for alt mode partners
Date: Wed, 16 Dec 2026 15:48:07 +0100
Message-ID: <20261216145401.476197359@linuxfoundation.org>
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

From: Joonhoe Kim <26rote@gmail.com>

commit 776fae6cb47633b4b718322a421a88d0755120b8 upstream.

Commit 25a2bc21c863 ("usb: typec: ucsi: call typec_set_mode on
non-altmode partner change") set TYPEC_STATE_USB only when the partner
flags were exactly USB, so that the altmode drivers set up the
switches, muxes and retimers for alt mode partners. Commit 226ff2e681d0
("usb: typec: ucsi: Convert connector specific commands to bitmaps")
turned that into a test of the USB bit alone, so a partner that
reports both USB and alt mode now gets TYPEC_STATE_USB as well.

On pmic_glink platforms the altmode driver programs the same mux chain,
and the two notifications are not ordered. When the UCSI connector
change comes last, an FSA4480 switches the SBU lines off, the
DisplayPort AUX channel stops working and the sink is never detected.
On the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) this happens when a
DisplayPort sink is plugged in during system suspend.

Set TYPEC_STATE_USB only when the partner does not report alt mode.
USB4 partners keep TYPEC_STATE_USB, as they do now.

Fixes: 226ff2e681d0 ("usb: typec: ucsi: Convert connector specific commands to bitmaps")
Cc: stable@kernel.org
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://patch.msgid.link/20261103135046.1654-1-26rote@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/ucsi/ucsi.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1356,7 +1356,8 @@ static void ucsi_partner_change(struct u
 			typec_set_mode(con->port, TYPEC_MODE_AUDIO);
 			break;
 		default:
-			if (UCSI_CONSTAT(con, PARTNER_FLAG_USB))
+			if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
+			    !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
 				typec_set_mode(con->port, TYPEC_STATE_USB);
 		}
 


