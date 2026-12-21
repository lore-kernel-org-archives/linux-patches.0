Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868619;
	b=ZHnEd0mO+03mQwdLtdsytYgDsQVORn3lZU8lrbOnzF+RIGnAIvPRMk8un9q7lbE9d0lV
	 VOk+zZX1ezy0+5jYHbJ95TtG2x74mTCkGuwwREs4ztgzm8+cFfWWm4DJV0C+apUg8ZkEo
	 1z2JRXg8wEQ0lCYtAnMvZiaZY1mlyezGzVMHUIacbLXyxjCw7dhpiQYYAG1DDf33RakS2
	 a/JWjrD/LTXRTEXjmZ17t6JhT00CPfQX0n7B/6TpF3A8vjMkXsHgFTKOSvCWAKmNbnbL1
	 wTjE5AnYl1A78fYXcqZH5MdPfj1kbq5MD/NHiL36FIa+oprxotCiB56F8laZPc44qZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pnB2qq5G1ego4wtDI6ftr//zE1vb9vnQ5+fIp9haC8g=;
	b=bXEoc7jEU0+yjdiZWpfWPWqaHFQl4i7EDMdtr6dxyOESGO1XGq+5ZeApC7nu90Gw1cE6
	 RcHYRW59w1QofxCQvm5BvS8kA57Ndas59CHDKpF6StzfC7tFbaEkoV9ieuxv8IsHOsPts
	 xP6Eep64LVE4DRZbC1uM0ncfSxy75nN1rUG4ROLSbNihilUnRtc3s5h2UwrO2HESzyHVh
	 WNRjHZJ5BujC9Yz5e25WDqBJXMMrfldbhtHC6arVy6aEu3fdUOPC1MoeTPKNfpoPldSFf
	 TbiSvsvgzGm5aYap6nToUXeewTq264p1/7WMTFIkiYdqqJ0Kujelvr4Y/ThACLJZMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5awh+Y5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33E5606A336;
	Mon, 21 Dec 2026 15:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5awh+Y5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613711F000D9;
	Mon, 21 Dec 2026 15:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868618;
	bh=pnB2qq5G1ego4wtDI6ftr//zE1vb9vnQ5+fIp9haC8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p5awh+Y5NzoHKCn2yvRqQWvuoOL+eBo3Ns6UH1Z93UmH2AKArrJtjHYdlEQl0mfJM
	 FAyly/oufCWZGeXyAtRwW3oz69qXkEVAuwlgLa++LHH+g0igr7DNF4900eQpFQci0i
	 8ElsRndbkRwLLcXjN6SLn+pjAu+Oi8z94eC+fGuY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Naman Jain <namjain@linux.microsoft.com>,
	Hardik Garg <hargar@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH 7.3 067/359] mshv_vtl: Recheck pending work with interrupts disabled
Date: Mon, 21 Dec 2026 16:49:27 +0100
Message-ID: <20261221155107.567559359@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Naman Jain <namjain@linux.microsoft.com>

commit 68d04e92670ee627f139e8bb89db152b17a6ff3a upstream.

mshv_vtl_ioctl_return_to_lower_vtl() checks for pending work with
__xfer_to_guest_mode_work_pending() before disabling interrupts, and
does not check again afterwards. A signal or reschedule IPI that
arrives between that check and local_irq_save() is missed, and the CPU
switches to VTL0 with the work still pending. The work is not handled
until the next return to VTL2, which can delay signal delivery and
rescheduling.

The generic guest entry code expects a final check with
xfer_to_guest_mode_work_pending() after interrupts are disabled, just
before entering the guest.

Fix this by checking xfer_to_guest_mode_work_pending() after
local_irq_save(). If work is pending, restore interrupts and go around
the loop again, so the work is handled with interrupts and preemption
enabled. Keep the earlier check so that interrupts are not disabled
needlessly when work is already known to be pending.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
Reviewed-by: Hardik Garg <hargar@linux.microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hv/mshv_vtl_main.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -715,6 +715,10 @@ static int mshv_vtl_ioctl_return_to_lowe
 		}
 
 		local_irq_save(irq_flags);
+		if (xfer_to_guest_mode_work_pending()) {
+			local_irq_restore(irq_flags);
+			continue;
+		}
 		if (READ_ONCE(mshv_vtl_this_run()->cancel)) {
 			local_irq_restore(irq_flags);
 			preempt_enable();


