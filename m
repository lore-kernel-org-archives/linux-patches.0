Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913658;
	b=xfhFJ+aEoA00WOB6kma0zyt7ViUCw0JkKaEcad0DRmN7RoYDeHhHy1peplkz9bEw9Weq
	 VHJn9iZKluEpL9P0drBA4+OYmntdhnf0bgZatPEue+vF3Gk9b3wYpJ7XY2pktw7U928GW
	 bhByOSsdPndL1zSW9MMTO/4P329kA+zjUgIw/zD6lw0sirJbE4p7TwmAaIbYllEdnoJgy
	 QOpshYHHSH0EiQvLYvb6/iT9vsyOj8sGgWSQ2e8tk5SkNPr50CW88XCIkUPwAyyA+naoc
	 l+h5Slt8XFQI+nzLXvx2xuIHIWi6p/fF83gBbquKj5gMh0MUVsTFQeToGW1b6oQhN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5CiYm1SaWyO4lCTOHsPYiAsIELCUylrrgt73/ADu83g=;
	b=NtidHGL228iEhOUA2jOetMhEHhk8U46suwICz8WszpDPcszc0CQHsfwpUuYJx+NhwUEB
	 OrMyMOcp2SEP9//B4xHNQfQE403RyvzfSc2mT2E0jS9Ixcp2+6WkMAJwLSvO+9UN+rPAw
	 aAxGTnERajQCpZkdSluARQ4JS9tZUhUMVK/EQ9RguSDW8gIxKDmgU8kJBYwzoRZ7qc2ZU
	 QP1cvf+szAJS5tReWq4pnASDjcvBUUJNh7oAs1zHqwK1lU7xkW64SijhYeS6cCsbcoTv5
	 pcFqnCef7yGm8Q1zIpGshBQrTV8EePBKGybAOEmTAjLkpHOZh1O3kdrc5jc4t+Mf46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2ApuK6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B8C606A31D;
	Thu, 10 Dec 2026 14:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2ApuK6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5B01F00936;
	Thu, 10 Dec 2026 14:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913657;
	bh=5CiYm1SaWyO4lCTOHsPYiAsIELCUylrrgt73/ADu83g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2ApuK6wf65X2L5Hi8iTGDhshBiSQbRttEJZgIAZBYEf3uWn9MqatgF+kapy/zGTB
	 5866Df1aKI1AQdyyUeKsJM7TYO7tEDMrffqS0BoELZmRDQoLGx36lDoY5j836JAqaf
	 sZpqPaf58NpcE4cIWhLPDzLS9jOqmQjZrOwnj2JE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.18 576/588] usb: dwc3-am62: shut down refclk on remove
Date: Thu, 10 Dec 2026 14:40:48 +0100
Message-ID: <20261210134046.473336851@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 9fb790aeb56b91c7c8a62dcc4bb64497b52f164c upstream.

dwc3_ti_remove() relies on pm_runtime_put_sync() to invoke the
runtime-suspend callback and disable the USB2 reference clock.  The
callback is not guaranteed to run: autosuspend may defer it, and a
reference held by pm_runtime_forbid() keeps the usage count above zero.
The following pm_runtime_disable() then cancels pending work while the
clock remains enabled.

Balance only the reference acquired by remove without requesting a suspend,
then disable runtime PM to drain any operation in progress.  Disable the
clock explicitly when the stable runtime status shows that the device was
not already suspended.  This also handles CONFIG_PM=n, where the runtime-PM
calls are stubs, without double-disabling the clock after a failed resume.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Fixes: 6661befe4100 ("usb: dwc3-am62: fix module unload/reload behavior")
Cc: stable@kernel.org
Assisted-by: OpenAI:GPT-5.6
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/CAGEsz8EXYLRxnOFOD=FxKn6QFFFTGhqDpsvs3q_dZw5dna8fTg@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/dwc3-am62.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/usb/dwc3/dwc3-am62.c
+++ b/drivers/usb/dwc3/dwc3-am62.c
@@ -319,9 +319,11 @@ static void dwc3_ti_remove(struct platfo
 	reg &= ~USBSS_MODE_VALID;
 	dwc3_ti_writel(am62, USBSS_MODE_CONTROL, reg);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_noidle(dev);
 	pm_runtime_disable(dev);
 	pm_runtime_dont_use_autosuspend(dev);
+	if (!pm_runtime_status_suspended(dev))
+		clk_disable_unprepare(am62->usb2_refclk);
 	pm_runtime_set_suspended(dev);
 }
 


