Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386798;
	b=zObILo0TcpZVA1kJvw/bGXChV+lRC58uSRSmmiuIJ7SIyLAGm2ougpKYkBfh6AaEbJdA
	 avdYPEW/acbzsZ5fOgPI0lZRkdoTQbty89MC4wK2nEwVefRy1zOqGEiSDvuIQK2Ii82Wd
	 3iN7itdaPg6K83vtPKu2QnM/ugHHdJM+PbaXXVR1Kgix0ci1YFFd68FuxDI4I09rysud4
	 +p9uC407SNeNGQU8jNA31zdmKkqsO1qXMDuwM/bjBOXg9Yzw0mPzNjwUhHxFbeuxW2N13
	 pfZ72Py7qtQKdoU4wsWUmN4CEui4Gw/bhpKrlcPW8qDU3PCI/EMqG5gi/2fchvX1SwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxphtAsxi9a0f2Qg9l+SZaU9JUvHjkAyfDrUbYUvcQM=;
	b=D+DBIrKQVEJGm0drKs3zJn/vUJ1iI3AWrLc0ELTYQb9xt7GkK433JxY6JUu8TA2lxdlt
	 HfnI59BAxdJbNVE9O3VZiqCmaQZbOTYJhNzamgNj6neCv6X3SGI5Q6cCQvvrZFP3hQvu7
	 xhuPZjSC9yIUm3m24bzkbol6FWSeCkcJrKTWZVGTA5YzyDv0IWtCSacs64S5hRO+2TAhZ
	 CooWueznJZQeFGpALkeCHlkNUnpi3DMo4NpYfeldbxAN5hrkqslSFvvRNtcrgJb54INGi
	 yvyonyTKWwrMeiQ0IVFxhAb1OPSQOCQNiaE7exGAulrHIOUN4Lu3tb8b5AKaNF3KhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfyOdo8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6DF606A332;
	Fri,  4 Dec 2026 12:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfyOdo8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6431F000C2;
	Fri,  4 Dec 2026 12:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386798;
	bh=YxphtAsxi9a0f2Qg9l+SZaU9JUvHjkAyfDrUbYUvcQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vfyOdo8DpMX/LiWW0ogWLRQd4Dl8+Hi35qGOk1xQLg471Pw62u8F8V83quGYrNRgN
	 NawYWh0UybOOhHB8e5fYsfjOppy4P5j/zw33MybVaRTCvkI30oF2S+oJvlIRKblmEb
	 wafA5QDfOT1OYQHE99qJwZh28TWhH//Tk3V2+LgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1112/1167] nvme: reject invalid reconnect_delay sysfs values
Date: Fri,  4 Dec 2026 19:08:59 +0900
Message-ID: <20261204100731.152925893@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f92fe8dea19c743eb9e4d998ae0384344dd40091 upstream.

nvme_ctrl_reconnect_delay_store() stores whatever kstrtou32() accepted
into opts->reconnect_delay without validating it.  The nvme-fabrics
option parser refuses reconnect_delay values that are zero or negative,
and the rest of the driver relies on that: nvme_ctrl_loss_tmo_store()
computes

	opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
					    opts->reconnect_delay);

Writing 0 to reconnect_delay and then a positive value to ctrl_loss_tmo
therefore divides by zero in the kernel.  In addition, a value larger
than INT_MAX is truncated to a negative int in the assignment and
silently bypasses the checks done by the fabrics parser.

Reject zero and values that do not fit into the signed int field.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/sysfs.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -339,6 +339,9 @@ static ssize_t nvme_ctrl_reconnect_delay
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }


