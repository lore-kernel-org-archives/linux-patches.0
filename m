Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382694;
	b=QoBuwyawYoqUZL6oiyylwG52qBPL69Cm+vZuJiWXwHGsrx5z6P/peIKmzs3Y3O48nmoT
	 4pVVq2gpg55WnbDC3uIylWxgRA/RhtXGJkh3nE9kViM+jB+AW5uvKHzdu8VBxlkCPbv55
	 nW4HdGYtSwFa5PONGuXXHNB4y97TtTcsSD+MGBA5yM4v3lK3zJtRocr7IOcg2CVx30dE1
	 f9IAPHHNvLf3WruBnmUn2fEyqo3tHUOkJsCbR0K3DYubnKu6I7Y7ALx5aY+FS0ce5F4kf
	 EOUCslUS6j5aOyakEqemnqLA1qbV3mzJvU5DDFppB2sNTRx2kwl1+R2lcDkWoEl8oGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ylE5FGOrkM+aAZ20pk1Kg7tLin47tImdZHT56Yo9pOo=;
	b=izyVaGRdEFmocT0pTZtjma4V6Lg8Cxh50lmQ5nVTXbgOLpYPSZ5U9EvHwmdc4uxtX2fN
	 8+k1ECqByRN/eXWauU98KxH3W6uonZXFyDXeUSiSUeB8KmeiDY0BCyTwobLtTn6/NXuNo
	 SKjh0nKmVKryYn2WwGUL7HEp3o8JkvMHCV4QydeFSJi4o+4MU7PnGCNuUtGLYqqojOBIh
	 8Y2cLw+JBGnVwXXNX1OSHWNoznoB+V2cW4w2TnoQg5uyjKqAbeYUFkVJeQMeaMt7A+6cZ
	 6fv39R+uvG3NpzzPGBAw2KecVhyAQZBh0/PWvdhokNPSCV7gQYH65Xcs/gwT7JGAZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O4JTymXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923E2606A322;
	Fri,  4 Dec 2026 11:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O4JTymXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0512F1F000C2;
	Fri,  4 Dec 2026 11:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382694;
	bh=ylE5FGOrkM+aAZ20pk1Kg7tLin47tImdZHT56Yo9pOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O4JTymXxBiBuU2ynAi4zpMHmSkF4VXLTILZhgvoSKZ2FDYDoEopEOTsBIMInxtnBG
	 SZ0SYmMCHW2jnEOhsShpNACb7yEzboIXESDkYG9hnxrSQs5v10PL3KO+ADsVOu+iSn
	 aJ1Is4Z/gQ1wfQgnahgwp053f7Etf4UC+E5btHio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 564/703] nvme: reject invalid reconnect_delay sysfs values
Date: Fri,  4 Dec 2026 19:07:43 +0900
Message-ID: <20261204100642.777460273@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -533,6 +533,9 @@ static ssize_t nvme_ctrl_reconnect_delay
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }


