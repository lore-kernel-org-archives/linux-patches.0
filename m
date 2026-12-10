Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911546;
	b=Pi+idCsBuSM5wlWyprKgg7w2GLmaKRbjq3jzOVIv0H/y8vQqvbeM2/jLt4+sVOMNx3Aq
	 HcLzuscnfYq+9P5HXfRJbGS8pcmGC4NO9U3rETxRV1UUX8bOh+FvNRaC1jPAhw6w9g6wA
	 jP7Fwkd0pB2bkoEPCqJjTTLP1tAAm51y59CNfl7nssGvykQs3ABnwLPoOtS5O0f7sMT74
	 aiS7CcalZMWeOABpwPzJXzJWiiC5cnIYvI+x0yZu1qHLH0MCuL214sXWZwWetDW4YEiES
	 uxo/gZTjwM9jR0YrXhiraVKO5DfXBy8yZc28Q41hTNW0I3BSoJuwesRYz6o6LHOLRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xzQeR51vXhoB7Uj5XSpA2Ekco3T3zw/JFXgxsa9smPM=;
	b=QtUySGupC4RxHLGqUJA5kt62ZOtq3QZLNbmQB/sDI/WVs01YGCtw+sfJ71viLawS4TTY
	 OXub9jIs4dI2CeUIXyx2a7+7p8xrJ1YTMs/oyVU7cjstiHw9wIH2pPnL+lwm4HEdXjnM5
	 c1Z+9dgCctIGBLFNU3Nze4LpqNGctS1oned2dEm38rpM1LOnK5JQVj3ge+YcK+bodeSLA
	 0bevBiFvWAG5CSpEeSelDcTjO+WfYXkjLhOLym2nvapvQ2oVSeUhx1eXYyilKfQU4D3yg
	 RtO/9OC9NNx5u56yyVyTOLu94pWstQSE0cLtApdFBCxFFFB6147lQfJOj+nJmPRikyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o0SElHmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50396606A338;
	Thu, 10 Dec 2026 14:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o0SElHmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78E71F00AC7;
	Thu, 10 Dec 2026 14:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911546;
	bh=xzQeR51vXhoB7Uj5XSpA2Ekco3T3zw/JFXgxsa9smPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o0SElHmt5QTH0Dqcg4sTj1LL1sxGuk6tmG/ZQERMgSUJWuQyEa22eF3xfCTYHiR6b
	 as1G1HqpVYHGHrKmufvm8+8VjHhyOCZ306A3jyRCQ+mIoJUS6HARyTGQ3e54go0hAs
	 BQw95PsPw6NqWu/xg9Xefu4Vu8F5XopBChltWYvY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>
Subject: [PATCH 7.3 505/509] usb: typec: tcpm: dont wait for the VDM discovery work
Date: Thu, 10 Dec 2026 14:40:52 +0100
Message-ID: <20261210134036.743134714@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit b1c46affc9961efabd8548013cd4197688ee489e upstream.

mod_vdm_discovery_cancel_delayed_work() calls kthread_cancel_work_sync()
with port->lock held, and tcpm_vdm_discovery_work() starts by taking
that lock.  This is fine as long as the caller runs on the kthread
worker of the port, like the work.  But tcpm_reset_port() is also
reached from tcpm_tcpc_reset(), which tcpci_irq() calls from its
interrupt thread.  If the work is running, it waits for the lock while
the holder of the lock waits for the work.

Use a flag instead, protected by port->lock, which is set when the work
is scheduled and cleared when it is cancelled.  The work returns at once
if the flag is not set.

tcpm_unregister_port() calls tcpm_reset_port() after it has destroyed
the worker.  Commit 98d00deb6ae4 ("usb: typec: tcpm: fix use-after-free
of the kthread worker on port unregister") put a test of port->wq in
front of the cancel for that case.  Nothing is cancelled any more, so
the test goes.

Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Discover Identity VDMs")
Cc: stable <stable@kernel.org>
Cc: Badhri Jagan Sridharan <badhri@google.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-11-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/tcpm/tcpm.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -539,6 +539,7 @@ struct tcpm_port {
 	struct kthread_work enable_frs;
 	struct hrtimer vdm_discovery_timer;
 	struct kthread_work vdm_discovery_work;
+	bool vdm_discovery_armed;
 	bool state_machine_running;
 	/* Set to true when VDM State Machine has following actions. */
 	bool vdm_sm_running;
@@ -1753,15 +1754,20 @@ static void mod_enable_frs_delayed_work(
 	}
 }
 
+/*
+ * Called with port->lock held, which the work takes, and not only from the
+ * worker: the work cannot be waited for.  It does nothing unless it is armed.
+ */
 static void mod_vdm_discovery_cancel_delayed_work(struct tcpm_port *port)
 {
 	hrtimer_cancel(&port->vdm_discovery_timer);
-	if (port->wq)
-		kthread_cancel_work_sync(&port->vdm_discovery_work);
+	port->vdm_discovery_armed = false;
 }
 
 static void mod_vdm_discovery_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 {
+	port->vdm_discovery_armed = true;
+
 	if (delay_ms) {
 		hrtimer_start(&port->vdm_discovery_timer, ms_to_ktime(delay_ms), HRTIMER_MODE_REL);
 	} else {
@@ -7280,6 +7286,10 @@ static void tcpm_vdm_discovery_work(stru
 
 	mutex_lock(&port->lock);
 
+	if (!port->vdm_discovery_armed)
+		goto unlock;
+	port->vdm_discovery_armed = false;
+
 	tcpm_log_force(port, "%s state [%s]", __func__,
 		       vdm_discovery_state_strings[port->vdm_discovery_state]);
 


