Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388406;
	b=lV2TkWPbPCd4AX636KZyT+CCWosx8bn8qJwQurEiURTbOgXDDqmYWJ4kZzL9mP1MTina
	 kuPXs4cWxkfWND3Y7lwYO8NCwqPVb1mjoQ4wIAQb1p3Re3WTVyKb1/QO6xvzAayiKjrlD
	 NF8dWzOBFnOjeDt5ZwkkzOQpX0eZY7YgE+Q83ZD2PNVqVFk1/Wakid2Wf0+E9wkjXDci4
	 /gJV+C6NLRtTtiaCs4WwqB98ZpSiWfm1aDMFANL+NR4UOQOMDOwj4Je/tBN32N6Sn8U4X
	 SqpY1bXQinhtYlt5mhHM9H/4cEZt6O1YTkzpjGqO7lFJcCQ5etEiHzJybDZvDxNiaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLFwJUrMK/pS5c5VSZHmfJB4zkz9dn2HSLHMvc6Hhzk=;
	b=PnWRB4PdqaiAEmIV4rnKzx1ipMt3vgkkVEuD14QNwhIL778c6e8n1fIZwZxHQGRdyKv5
	 ABxxp86XXRiMsaOrzKmwQ3vsOEvhHdh1PRvfLiGxnLNAvtc3NcObJsQ52XnwPZIjjiPFu
	 ZSHXYJ9eBYzMHn3Rl6ArLhT0JYOApF3zpVdvuVENn/E/R8A8VbpkQligPvtWNxWq2ESFB
	 YB7PIlp5LSlCUYovyKHU/qsiDQPTO1nxFO3QS3gpC4FK4uegT9IQg7E3toWa1rIiHiIdk
	 svfknwNrVBiUOun5zlVmyDKaOXU4KV8WkwJxGmV12PE4dMcYy351JWteHWnQJn5L56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkyvQR70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D093606A322;
	Fri,  4 Dec 2026 12:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkyvQR70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192D41F000C2;
	Fri,  4 Dec 2026 12:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388406;
	bh=hLFwJUrMK/pS5c5VSZHmfJB4zkz9dn2HSLHMvc6Hhzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkyvQR70Rt1ZLBhcqW/oGmWlyyMNJZkvTbhz/8Puvg+Nk1OJdzPZSAsZtYuWLSl8U
	 7+Pa/Zu8sNFnmRTWgUSMizU1L/B07xvjAiByOWVjcMjlEi1tiwba3RUuX+w83hjX33
	 8jKp22l0ptAIUfkOoUtwBrsHzDtvXGKuv/NwGUWU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Vladyslav Tymoshchuk <tvlad744@gmail.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Hiago De Franco <hiago.franco@toradex.com>
Subject: [PATCH 6.1 0600/1059] usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty
Date: Fri,  4 Dec 2026 19:02:11 +0900
Message-ID: <20261204100659.670909644@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

commit 78585f90feb3bbaf3b1c642294c8c47e451dc3cf upstream.

ncm_wrap_ntb() aggregates datagrams into a pending NTB, which is sent
either when it becomes full, or after 300us since the NTB was started,
using ndo_start_xmit() (eth_start_xmit()).

ndo_start_xmit() returns NETDEV_TX_BUSY when the TX freelist is empty.

For regular packets this is fine since the networking core will requeue
them, but for timer-flushed packets there is no logic to handle this
situation, and HRTIMER_NORESTART is returned from ncm_tx_timeout()
without checking eth_start_xmit()'s return value.

Under sustained TX saturation the request freelist is empty most of the
time. Since the timer is never restarted, small packets keep getting
accumulated into the NTB, until either TX_MAX_NUM_DPE packets are stored
or NTB_DEFAULT_IN_SIZE is reached, which is an unknown amount of time.

Check the return value of ndo_start_xmit() and restart the timer after
another 300us.

Cc: stable <stable@kernel.org>
Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Tested-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Reported-by: Hiago De Franco <hiago.franco@toradex.com>
Closes: https://lore.kernel.org/all/20231204183751.64202-1-hiagofranco@gmail.com/
Link: https://patch.msgid.link/20260817192638.437798-1-cosmin-gabriel.tanislav.xa@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ncm.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1153,6 +1153,7 @@ static enum hrtimer_restart ncm_tx_timeo
 {
 	struct f_ncm *ncm = container_of(data, struct f_ncm, task_timer);
 	struct net_device *netdev = READ_ONCE(ncm->netdev);
+	netdev_tx_t ret;
 
 	if (netdev) {
 		/* XXX This allowance of a NULL skb argument to ndo_start_xmit
@@ -1163,7 +1164,11 @@ static enum hrtimer_restart ncm_tx_timeo
 		 *
 		 * This will call directly into u_ether's eth_start_xmit()
 		 */
-		netdev->netdev_ops->ndo_start_xmit(NULL, netdev);
+		ret = netdev->netdev_ops->ndo_start_xmit(NULL, netdev);
+		if (ret == NETDEV_TX_BUSY) {
+			hrtimer_forward_now(data, TX_TIMEOUT_NSECS);
+			return HRTIMER_RESTART;
+		}
 	}
 	return HRTIMER_NORESTART;
 }


