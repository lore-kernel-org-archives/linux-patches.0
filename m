Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914450;
	b=lRDUC7wZqOkX0tltIowyHgHiWzZwJSF3IZ1sisghjHsBbPRHEGYiquE+T4GJ8ObBoZ4A
	 +P76+9k0FyM77Z+G+GUpvjLY5XRb+iE1QivHL++SHGM5OHpKvoQ6HznwK7yu830jfs7tn
	 C+wWwBbS1mi/89V9BzqxkuMHiQ5neTPjSH6NRDSxm3IvIB95xBmtHiHymvWYTyvPbZ5pc
	 HosAEJQc3d+0h28zrJaN2BjOmxzW+jxYJ4Ksd5/LUuokfXO1327OGy4+q1M+2FwtNW3Ax
	 9/SRJDTDftF9E0sgwNk3QH1LYHWcAJOm3EgE42SE7OsjACmmEDVxNRyvfkCLkVcgzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bArIj2PrekiuOL6mBZMAfLYKErLpnn3ckGnTBcl5VFM=;
	b=pJYyxLrglFb3y2zouf6Cer07BmNkNiDrP02geirujC8YpEbENfIkCrGSx5P3w9/nQz/n
	 2G/7U/HiWKqEcKncAaesPMDlWuft+bjQq+Tp/Ktn6oPpth1SUvHB3dAFcJdDcm2I2rHWP
	 OyUkck/yE8ilr6ji3mxlWNw7etWHI90W2lvhB1mW2Ic44nh/Tw3DQQnwk4BODC+raSFTC
	 FeIyS0lYR7/0a9Fyj03wmG1NGJAMmuI3nrWujDbKE/M9w5viSazt9CQ5CzW7xrxQl+QDv
	 cXrLHPHR3z8STtWvz8YSvINbn8pVsN/FLk6KIC0vr6D/0YdCgKYYumfKL3Jpx7ZFEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RI/pUKJ8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E3A606A325;
	Thu, 10 Dec 2026 14:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RI/pUKJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169E51F0092B;
	Thu, 10 Dec 2026 14:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914449;
	bh=bArIj2PrekiuOL6mBZMAfLYKErLpnn3ckGnTBcl5VFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RI/pUKJ8CuRQ5Op5TWlsMRm9XyuNA9F0kEsKKySu9OCn5eIBhJf7DXuuQG2Q/fl1x
	 +etOXxCJD/3xTO2wBCKiWXrtS2H4YgqSPPX6vqxkupH6QosBL+tSQAwTvby4OkP33K
	 RyZziYQFI71ZhQCPIo7Ja3vhomewtaedPvyjTM8c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Vecera <ivecera@redhat.com>,
	Petr Oros <poros@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 273/592] dpll: send the device delete notification on the last unregistration
Date: Thu, 10 Dec 2026 14:35:44 +0100
Message-ID: <20261210134039.397997589@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ivan Vecera <ivecera@redhat.com>

[ Upstream commit adaec0098d5d81c36e8d85c0b7ccc9298e70741c ]

A DPLL device can be registered more than once. mlx5 does this when
several functions of one NIC share a device. dpll_device_register()
sends the create notification only on the first registration, but
dpll_device_unregister() sends the delete notification on every
unregistration. Removing one function then tells userspace that the
device is gone while it is still registered and still listed by
device-get.

Send the delete notification only when the last registration goes
away. Send it before that registration is removed, so the message can
still be filled.

Fixes: 9d71b54b65b1 ("dpll: netlink: Add DPLL framework base functions")
Signed-off-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Petr Oros <poros@redhat.com>
Link: https://patch.msgid.link/20261125170234.294969-1-ivecera@redhat.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dpll/dpll_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dpll/dpll_core.c b/drivers/dpll/dpll_core.c
index aaa576562ae42..32ada393af653 100644
--- a/drivers/dpll/dpll_core.c
+++ b/drivers/dpll/dpll_core.c
@@ -485,12 +485,14 @@ void dpll_device_unregister(struct dpll_device *dpll,
 
 	mutex_lock(&dpll_lock);
 	ASSERT_DPLL_REGISTERED(dpll);
-	dpll_device_delete_ntf(dpll);
 	reg = dpll_device_registration_find(dpll, ops, priv);
 	if (WARN_ON(!reg)) {
 		mutex_unlock(&dpll_lock);
 		return;
 	}
+	/* The device goes away with its last registration */
+	if (list_is_singular(&dpll->registration_list))
+		dpll_device_delete_ntf(dpll);
 	list_del(&reg->list);
 	__dpll_device_put(dpll);
 	kfree(reg);
-- 
2.53.0



