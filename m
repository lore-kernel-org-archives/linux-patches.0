Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439576;
	b=hidXilOwrWBRKZ56izCeU4+BX/LYycEyqR5BTSxsNia/vxbDch+oLYJ1UtZU+wqYKYuC
	 bwQCF5QpMEiI44xiKxKmIupshMvyLY9zLZjC+vSFxNu8QHK0aHzNznxuKZQ3TAFOXeU2X
	 aG3iZqG1U3SB9RrPxo9lkLm/KeNfWKv6yDwVVGZvqzhdBF5OGO8+6UaMeBSm8QlpWecAJ
	 BBuXwflbtGJu6TxXc08z5ojgEmbq734La3bSWLDtm8wqTH4vW2//wZMfXHcp9O6cuschW
	 phXrrfMiWfTw814wDpiOlTekNTKPRCISe0v+Gc1AJwmr77su+yncw0P83YmlG3vEVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=azlUaYkg04O7MHhSJrTtlOL8UerQxE3J+gxTUPMk+qU=;
	b=JJzoHwihiMXGPwxOYtkJbOVsEvHH5zeKgWM1RVyn/ro3CNAGzmRQqj4fmp41Q8cUJfhm
	 CORpqFhxAEDWlVQSPRlvn5zDdVSTNtK0nWmSE7SZbTolTN1wndXFgbIZrpoGBA4GuuOE3
	 HTLWX+6mnQW6uqNieYOrRC5pdQpXpdFjrxNg2NL2JGoGJbxvK+ylZW2jAWKAjdz2sPEWZ
	 FJ255Man6gbnPRbcpr7rRe6Y2gdzSim3f8+M/HMMseG4W8OCwaqQ9qizfqcpDwIxMfcBu
	 p2O3BdQb8q2GwBPPbMtuU5hT7QRirheY8M8sHTlxwsEw6Y8lWsekk5f2UHfVKjOoFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5XsFZxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CBD606A31D;
	Wed, 16 Dec 2026 16:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5XsFZxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44C21F00936;
	Wed, 16 Dec 2026 16:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439576;
	bh=azlUaYkg04O7MHhSJrTtlOL8UerQxE3J+gxTUPMk+qU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u5XsFZxD6l5/Vuvcutml77+4EKCiT515iSXCPIAAjW1kcjJZasG65IYy+etWjMs9i
	 9ppzVqsTTVYGClRdKbY9O3EvdiWIv2B2d9dwKbRwJyiKZh3OZiPu/b9No6me20pXjg
	 CjphomBOka88FNB29G+5EuHpTW1pAqnNlbv/X7+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 745/986] Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
Date: Wed, 16 Dec 2026 15:50:04 +0100
Message-ID: <20261216145346.770295527@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 0ce50f9fd7b29ecc92f105c63c6f000d5cf7912f upstream.

Transport drivers such as hid-rmi remain registered and continue
delivering attention reports via rmi_set_attn_data() even if the
physical RMI driver failed to probe rmi_dev or was unbound via sysfs.

When rmi_dev is unbound, dev_get_drvdata(&rmi_dev->dev) returns NULL and
rmi_set_attn_data() dereferences drvdata->enabled in interrupt context.

Check that drvdata is non-NULL before accessing drvdata->enabled,
matching rmi_process_interrupt_requests(), rmi_driver_suspend(), and
rmi_driver_resume().

Fixes: b908d3cd812a ("Input: synaptics-rmi4 - allow to add attention data")
Closes: https://sashiko.dev/#/bug/linux-0165ea80-0dcb-4d48-96cf-e2c1532199a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-7-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/rmi4/rmi_driver.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/input/rmi4/rmi_driver.c
+++ b/drivers/input/rmi4/rmi_driver.c
@@ -171,7 +171,7 @@ void rmi_set_attn_data(struct rmi_device
 	struct rmi4_attn_data attn_data;
 	void *fifo_data;
 
-	if (!drvdata->enabled)
+	if (!drvdata || !drvdata->enabled)
 		return;
 
 	fifo_data = kmemdup(data, size, GFP_ATOMIC);


