Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913660;
	b=sBx1shXN7ONAMG6Mp+ZLVMXG87+/Abw5Wf7facXdWiehG3MoV0iCeA/RZr/qnXFXaUBU
	 WyCec/Oc9gLdy92HlpeF4vAgs1Z0XraJZQ5dqHzd3zhsNpNFwmM3pi3Mr/xoB7mklj1d6
	 TVhsoO+j9PVsiw/y6A7cbYL7/OdakaFUphQfOefPPbpWpSYfFJ6DMXJBDhqr8emVB30iG
	 AHCabBqCB2BfKv6ByruRxom6HjH6eetEvfcU0YA8hT49PZfevEAU5njI+g0yN2DDvucZO
	 DEmHNX/E07Z7im1cNQxAcfJWIJ/fpp9smmMLAk4mTCNl3YQigd0YCXU9T3rNBu+jCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7+JiVSvmDRvHDQO+pNhbv+LL1JDlLPFkKywdV7+s9I=;
	b=IvkToZkQDGG+IwGVbcXFTluru4ZklVWgFbvb2jbVdZEkXp0apSJKqwaQTw73lHRqbRlQ
	 C6r3iMEPYexJicRZasFLY3fYYXECSmsEbdXl8Jm6LyFyuZBnYewsuvzxq0fp6rndSBZbP
	 xrPjntakrFc5lglPOrLNnJ51SIlzOLlhbmfpKHqla1uZ8Kr/ZF0nBiIR5vo+W7ELaS0sx
	 kPXfIJeRwCh7O5sBs4Q9q+JrhCjQ5aPQpBxFi+PbdXb6DTweii+TfVhGlZDtVTH40TzNS
	 W1oC4wNp7rbvQG12wjl4NCFF02URJf/GesmKd9FBeHdCCK2WLY8+l1SH5lZP7v3yDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CY1lUP5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DF1606A31A;
	Thu, 10 Dec 2026 14:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CY1lUP5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313B11F0092B;
	Thu, 10 Dec 2026 14:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913660;
	bh=V7+JiVSvmDRvHDQO+pNhbv+LL1JDlLPFkKywdV7+s9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CY1lUP5UYaekCfifom0zOl8yxR1s4u95NQjCmg40MjfjwJwIBc2a/mWJM209Y+bTX
	 3QdkkSGR+nVaX4yqNVf/3ZR8MSBl/mKOXZfwtf29MZpJla/6g4B9xp6MPeTMyQEioz
	 0ygFPk4TGR7WOA9778NhhUGFN4j3vjjc6XNvSObc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.18 577/588] usb: dwc3: host: fix props[] overflow when all quirks are enabled
Date: Thu, 10 Dec 2026 14:40:49 +0100
Message-ID: <20261210134046.496963760@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: David Collin <davidcollin899@gmail.com>

commit 81cd3d5170197e618526927d23619ae6ca22a2ae upstream.

props[] is sized for exactly the number of properties
dwc3_host_init() can populate, leaving no slot for the NULL
terminator property_entries_dup() requires when usb3_lpm_capable,
usb2_lpm_disable, and the <=3.00a PED quirk are all true. Size
props[] for one more slot.

Fixes: 8da7644493b4 ("usb: dwc3: Specify maximum number of XHCI interrupters")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-2-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/host.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -129,7 +129,7 @@ out:
 
 int dwc3_host_init(struct dwc3 *dwc)
 {
-	struct property_entry	props[6];
+	struct property_entry	props[7];
 	struct platform_device	*xhci;
 	int			ret, irq;
 	int			prop_idx = 0;


