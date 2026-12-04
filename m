Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385687;
	b=S4ojouxuJ/0gninMccmanGOu9AGdpgNhN78l3pRIaD3yMje3BVvlwSAmI7yic8tR0huz
	 AoKsitY5UPBRoy61KychoE5djHMHc2yo3ebNu5aPJZn2QgSEkCVYf3D7xp3aDwbxkhOU7
	 rViNdcji8It5CZETQ8gXsXRctgzSg1ou4rpo1MmRqCaS+uJtracIqK/hAxjIBX8RjjKeO
	 INuf1owJdTo2Gs4jlcFchRAVpG3hnV+Yz0o2IU+la/5zlrd/oI6du/+uHbF3B65aGxGRh
	 8ZaGDQdAXMWPF12uG0lh5t5G3p76CEvJcvwS0wNSodeR53A22shmbqDjX4fwhvKGqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tbkuDn2X+OVjeS4zV6PIujSfexeQCl4oi2FUyiSfmP4=;
	b=2PnM13mW4Y2r9dugwj49lRSBsVIHNZMBMMKJpZphKuBMOc7GPPckg/6cVKHe1XJuua0e
	 aDovsBm7btIZJ5fbSi+adCegoR/9xj2TBEzmZmQgZomOQd6ZggBKocyynI6mpg2MVzpVh
	 845hh/0UQCQL7sb37HUPdAm2lwPZk0Z3Z5mdtu0Xe42CEGD3asdLi0IJI+FuWd2LMj93i
	 Ckhoxfzhuxfm13tQhc1PlerBmlzuM6iowLxohKEi6VT/93n3laIPdvtgIS0SjbKSCp35F
	 3MeQdSlmUEa6rWR9ilOsyv561yz0MjmCp+HubQ+fcZ74v50sYVr7Fjyk9NHsoTDCxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1Mx1Dsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CBC606A322;
	Fri,  4 Dec 2026 12:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1Mx1Dsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1341F000C2;
	Fri,  4 Dec 2026 12:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385687;
	bh=tbkuDn2X+OVjeS4zV6PIujSfexeQCl4oi2FUyiSfmP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1Mx1DsmIbgiRnjMfgdAVvmuTqKIjWj9WPUisjVWUGg6t910sWr3x7X+2eucWtpOZ
	 +ip4wYKia8MRxTZU6pdttdugZKiYe71PHIR+NZtGg+PDiS7jA+PWf1QN3f+as3SZVl
	 q9ROHMMiOJvDZeUFDvtNjhKzEWtStVKI9lPC2Urw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 0652/1167] usb: dwc3: gadget: Clear delayed stop on End Transfer completion
Date: Fri,  4 Dec 2026 19:01:19 +0900
Message-ID: <20261204100719.040925704@linuxfoundation.org>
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

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

commit f2bd20f92a7dc68980a6098397503067192ce63a upstream.

When an End Transfer command times out outside of the SETUP phase, the
driver sets DWC3_EP_DELAY_STOP to retry it on the next SETUP phase. If
the command completes in the meantime, the flag is left set. Requests
queued to the endpoint are then deferred, and the retry may end a
transfer that is started later.

Clear DWC3_EP_DELAY_STOP when the End Transfer command completes.

Fixes: 4db0fbb60136 ("usb: dwc3: gadget: Don't delay End Transfer on delayed_status")
Cc: stable <stable@kernel.org>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/c28a9660f7b6bfa626077ddcfbadd50e6b503f86.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -3862,6 +3862,7 @@ static void dwc3_gadget_endpoint_command
 	if (dep->stream_capable)
 		dep->flags |= DWC3_EP_IGNORE_NEXT_NOSTREAM;
 
+	dep->flags &= ~DWC3_EP_DELAY_STOP;
 	dep->flags &= ~DWC3_EP_END_TRANSFER_PENDING;
 	dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
 	dwc3_gadget_ep_cleanup_cancelled_requests(dep);


