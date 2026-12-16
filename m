Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436720;
	b=Z7K/C0vU5OtGMbu2Gdya5b0QmBSlbYJxENYFWNne3ZfB1NeTkiBCHFmupICHOJFSW+sl
	 sjRbzc8C2wJ3j9gP7WVOECRzG0DMo7dDMoTQqKu1I3K5993Rb/+MoALlaEhKb50b5Y7d5
	 tSywoisq8U4o0aKMmBO1j31UjSvW8M+Jq+mh5u0Z0Wgn7gvDSdmo3Rh8oZzO+equ4sha3
	 l9jdgvz69XCXrFx4SOlo+3epAEzXo5UW1yj5chuizF/wClmNUxLEaX4p4b16nDtvj8jom
	 DmbL3yi16AKEyKnkbrzdI3UdN6AfQc0VExWVrJBu8B7gzc8hadBCzNMoAFWV2o7dd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nIq4q1zxHbm/nPBYf3NL9DEyxV8I5sFHWmCqk7wALU=;
	b=EXzY6Ll+hrTeckVAkLZFy+q/4QNTCCYv4BU5Xa16JzcTtOf3muqVEwGApmnPAv9edXVm
	 Hz5dBC1EefG0tpf3FyYBWzGZVJrXTw6qWxleWso9CEMjG5zM402T8ajtirvyTh3CgT0Ru
	 hoG+auEpK9JimwukizfGyDfgo8q3KWfBH7+lEag7V7n77BpgfPebF4Da8uO8iasUwqMyF
	 1oQcwC3+pzrp/TRLk31suFHjEg3g48RmVTEBreCFJytAwPSDdFLr3KDqukk49dQP6QyRw
	 2svDp47z2+nZ/U1tpQ3+yzl5W4Jss1yzEtAb2etW5GxD0brqm9WBtAn389mVpDYSOKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xAfGVr6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6914A606A321;
	Wed, 16 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xAfGVr6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB94D1F00936;
	Wed, 16 Dec 2026 15:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436720;
	bh=4nIq4q1zxHbm/nPBYf3NL9DEyxV8I5sFHWmCqk7wALU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xAfGVr6KvW/AWjH01xNBmuUETm8L9IuKTzr6CeI+bIoYoYVUmjptPoD8ctAEeoUob
	 7hYcfuMrrGfdGnBt02zgtoEdbL6fST+a9fYP/OSyVhjLnSY3/SlRWY65BfRwjqUDTU
	 VJC//yvbvi/Uhg/S+XTy9EUmZw73pBLiKpsuDQdM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 035/986] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Wed, 16 Dec 2026 15:38:14 +0100
Message-ID: <20261216145330.369993851@linuxfoundation.org>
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

From: David Collin <davidcollin899@gmail.com>

[ Upstream commit a3fee4e3cebe7094864b0c9d0a6176fc7941ff45 ]

dwc3_host_init()'s error path frees xhci via platform_device_put()
but never clears dwc->xhci, leaving a dangling pointer that
dwc3_host_exit() dereferences unconditionally on removal/shutdown.
Clear dwc->xhci on the error path and return early from
dwc3_host_exit() if NULL.

Fixes: d07e8819a03d ("usb: dwc3: add xHCI Host support")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-1-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/host.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index effb703baccc7..4d2612604a2ac 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -218,11 +218,15 @@ int dwc3_host_init(struct dwc3 *dwc)
 	return 0;
 err:
 	platform_device_put(xhci);
+	dwc->xhci = NULL;
 	return ret;
 }
 
 void dwc3_host_exit(struct dwc3 *dwc)
 {
+	if (!dwc->xhci)
+		return;
+
 	if (dwc->sys_wakeup)
 		device_init_wakeup(&dwc->xhci->dev, false);
 
-- 
2.53.0



