Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912418;
	b=h8wzeGYM5dNTBd7rC/WR2NyvXorPwFlO2YLlm9zWY36C6JHG50TAFcEJyBXqNpDz+5dS
	 gKiwZ+zYHvTcFQVkSCc0HxXMyWBXAg4Ae2nWTi9+xv3lXw8NBGcdJtuLIJ+UYimBEGbMi
	 UTQWgxpEhn9xwRKdBBmpg455XQn3I4FC1QaoCg1yrEOv0lf7O/XZbCf0e6LAmPPT+OTQ9
	 vCKcuB+igTN4sxJvce7/GCGrvu+lCcGr9RLS+nO73l6y9KiyLqEXqV8EKjZsDxFWw/qKb
	 EMdjBVLGICkLUWEyPXJwII/we0uESj7Qp6WiUOGc6WEsW1Ihvb0cQYtROHhstWbZTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZOHtc1rPBbhWJaj2mt1XRgvkUjfJJ9XqIKZmVdln9wE=;
	b=tOP2wDgIw+so0akApf+gLA4ly2ImGKeiz1cYmKO4b7TfN2zFUQST8+cAQ6RHkm0GEATY
	 HtqJ6HrGrC5kfdSc/gkg5+mCyFFcYOlWcdccogKt0YpJ0h+cNfTJ2ywzpNVI6nkvWsa6G
	 b+uDCU/QRjMmGS37FVWZIIHZ7hzLfai1ketFExyOODcXDrNTRfBzp/E7HXnuPVOfU27Ci
	 eXMUmLP7TEzJdPUBSYahkB9A9FgJaD803vILeFPuMNd2li3/14JKBj5NoAMRRoem0YP+/
	 PWXaTJCc7++6U7rk7GuaAxyJCqQrdyFaJiNSvmwGmtsjAlsvDF16aI96E1Pdce1xJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1XW26iY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BCD606A335;
	Thu, 10 Dec 2026 14:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1XW26iY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACD21F00936;
	Thu, 10 Dec 2026 14:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912418;
	bh=ZOHtc1rPBbhWJaj2mt1XRgvkUjfJJ9XqIKZmVdln9wE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W1XW26iYAoxtdtERpSddxWY4iOiCoemuOXRNI48PMZyf7AN4AhZWLMSXvjGTQFAON
	 EilsNPjZIIDlQWjufS+uO1jJ1wnUhPuqeFw6S5LQg6qXXI1HY3X8pW78B+rLTWRBVG
	 S6hTflWDheTr7NqqyamuQHrEJU1uaJFgTB1HkmZU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Vecera <ivecera@redhat.com>,
	Petr Oros <poros@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 270/588] dpll: send the device delete notification on the last unregistration
Date: Thu, 10 Dec 2026 14:35:42 +0100
Message-ID: <20261210134039.042797158@linuxfoundation.org>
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



