Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911574;
	b=G2/hnzR67FH30RRDYYwApqny5nkG14NNQoAbqgyQQjh3c5ku1o5EPJJ1r6UdfEj7CXMp
	 tJOsKRoLCMkFImQ8fXkMxfC61jBlDIZ5iHZa+7Ud+hVPQkYyO0YWF2kE52yhAzHMfmHC6
	 Q75gjiAvfMZ++vVVQgL07zS5XdmNl0fB6wqTEPFXg0Nbf0Ea05MUF34WSj3c0y4oOUO6i
	 ntW8FkbNr2Jn5ceTKlhsY8OTNJsLOz5Z9OU6IEfAgMdXFeGTLuEiiwYShDaG0I7tH7g55
	 P3qGbF7+9yPoWXvO1XjLEBdLa6Nj1oIQSpciNcm7/tDiGXk6bkEdc4OxcdR1af+7M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M6MYdFMfb7XFM+y3sDcX8hNT5Mh546l1OtkEduYpe7Y=;
	b=3mN+EbznfKg7Jf7NtoGFQfPJy99HHDEcfNYjM23jANio6PCcJ/8PYL2DKde2RYGNnmvj
	 NvabQ8+wlCWoTTBoNjkuJzk+hB86Z/oYaZRQLjkfyLZcpdZR4CQ5m4e+Vm4+yX4T/fbyT
	 1HyUjU6UxSCZQWTlP6VRNFZOSWzxW90/+s1Arw2q0IdQNLaYy9mhVPStQ53UkD7lgIwlp
	 pJJcht1ZY0xd2X1lVPTOTMTLiJCO4AGx4WE+UogPr3yENOe9nZjsg0eZ/2CI4011R7nPi
	 iEyGKxMsXk9L7oI1Oxtg88zNWfa/bw5PCncLFBXSSpkjuj87oo04Avi6Mnf67A0WC4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vXsmDb0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E413606A32E;
	Thu, 10 Dec 2026 14:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vXsmDb0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702551F0092B;
	Thu, 10 Dec 2026 14:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911574;
	bh=M6MYdFMfb7XFM+y3sDcX8hNT5Mh546l1OtkEduYpe7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vXsmDb0C7uaxqLsND+th8twwbXeFQDU9m/A/6OkTodaSZUgHpyBA7hU74PoxnEIhL
	 tsZDKFZJ9z8LESaHfQfZ+DLkV2oOcAMinSEw5V+LHD08F+/Rb3EsQ9iqNr8gw/jrkW
	 mF92UVk3GycyErrSZ+Xowv12diZk0/kLTQmt9D5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 7.3 496/509] usb: dwc3: host: fix props[] overflow when all quirks are enabled
Date: Thu, 10 Dec 2026 14:40:43 +0100
Message-ID: <20261210134036.504516634@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -130,7 +130,7 @@ out:
 
 int dwc3_host_init(struct dwc3 *dwc)
 {
-	struct property_entry	props[6];
+	struct property_entry	props[7];
 	struct platform_device	*xhci;
 	int			ret, irq;
 	int			prop_idx = 0;


