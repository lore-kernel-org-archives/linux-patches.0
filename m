Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439724;
	b=4HXlbrEe1gGnp6ts2vP6I/Cn+vogvf9A7gFfwUaL+po0JjE8W5LXxGSr/YsPasGWP/ju
	 I3mpXPiP2I10kzAXy5OQxBV6WKfGDS2SihBRLFGgYq9w9PyvDjmtkUSdEUhoMhlQFyW6+
	 jepuxbI5riCUhFKiDwLSMY9bHFArgk+xrf5daPfB8lgUoq03K+XnS8fiYjqaS+LjK+RWU
	 E5i+76esSfa1CQznGO8q7P/GWBHGmpxCJ/ZaM+FrfJXSrInEBJ4q+f1fqhNfZBs7/myO6
	 twVKN6HrAQGLeW2oKLO0WoVlZhCFGUzXlD3LCzGQ+Ii182jof7+HPXZY1R6FJfKf6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VfnBaohhqjA7SHUgYHSDVlA1ilInfUdPhLux8vbeKXo=;
	b=JYkn46DdOAgDFEyZwnIM+eOTWwCzeiKp6pWWMeDDsr0a2PD7Z75oUAHWRDM5BgnCwdSJ
	 55YZNhmb2G25VtnJyy3SJBlkFaPSZg01to/jzQ74mWORXIQDRYjCMuhvxKDBfiXyBs1WH
	 3ep2lc+ayRnX3twl2I5mX8RPHQla8q75IdKks2anwEOR73PZJ2eTdYlxWYDg9U1H7kKNO
	 1UghEUh4DO3wrEtw3upNTju+0up65XobX7TyNxStXAurKO5EtOVN1IERZNIPxBThQafQX
	 B0wT6WNsuSd1G3N2Zs4Y4H5OpJxf4pkJNpFpuyhfNLaw0qqv9V09kUYJYZAh+K5jU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1mTlSC0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA079606A31D;
	Wed, 16 Dec 2026 16:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1mTlSC0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E861F00936;
	Wed, 16 Dec 2026 16:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439724;
	bh=VfnBaohhqjA7SHUgYHSDVlA1ilInfUdPhLux8vbeKXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1mTlSC0MI2QM4F3ukOQfngfVmsQJRxwlwX/FFEuSDcpC0iUL5J8F1pk+EY8ZwMJLC
	 TGPanlUNaeEQ2dO5UYyL1x7iNWmt/oKO3dnBm2H0K3LqUkEb0ct0uoaa/7B50Ke5bF
	 fl0NBZnNgMwfsL2ICkAQIJbnTzd1GxAEsaS4xpbU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 761/986] memstick: r592: shut down the detect timer on removal
Date: Wed, 16 Dec 2026 15:50:20 +0100
Message-ID: <20261216145347.159347101@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 3552d128d3d31c2102061e11cdac3468cf3bb592 upstream.

r592_remove() deletes detect_timer before freeing the interrupt.
A card insertion or removal interrupt can re-arm it in between,
allowing r592_detect_timer() to access unmapped registers and queue
media_checker work on the freed host.

Use timer_shutdown_sync() to wait for the callback and prevent
re-arming. Keep timer_delete_sync() in r592_suspend(), since the
timer is needed again after resume.

Found by a static analysis tool under development.

Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to race condition")
Cc: stable@vger.kernel.org
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/host/r592.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/host/r592.c
+++ b/drivers/memstick/host/r592.c
@@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *
 	/* Stop the processing thread.
 	That ensures that we won't take any more requests */
 	kthread_stop(dev->io_thread);
-	timer_delete_sync(&dev->detect_timer);
+	timer_shutdown_sync(&dev->detect_timer);
 	r592_enable_device(dev, false);
 
 	while (!error && dev->req) {


