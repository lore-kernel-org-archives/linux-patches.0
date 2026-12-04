Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385718;
	b=NjMRFoOe30lE7PBrk+ITaeGucymKLUlzDZvOlSu0kmNIJGOJ/mS3y1yBsnFSwI5GErkk
	 vHKZp/yFWEemQErm4SXB6Uz0eMa1xsgFwIvAmN30AiytV/ZsiSHcBaRhihGxepD5/AmUB
	 vZ/+7cl5j5pQcDDLvyLBRaLPzTRtxpYKGhLI3r7/qKalsGVHMgth9BbB64zVU4SFYNdke
	 WX+rlqoypYZ6huY96nJPC20GwfIAWqlqnqH9vyyiMQdx7gJZeuoLZ5lonkpJQPwPj/IuQ
	 ja4TOKRPssNYx7Lx9k1PyKKLkgIx6/y7iGo1hrmtHNDNmFOqa11TSC1i03ww4ahnPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yhBqLlJthN6dcUMzs6pJU4LqMI6uv2ildnHmiQvNI2s=;
	b=wLknvsT6tNbKSAv9cE9lhZ+TWG9J9ZZVWx/kQIsPi/0PGvhVrj12JJRLm2zlWsXVxyGh
	 qyLddQ/7a9gd2GgdyqJO7Szme4EBuhLcKKlaaZ6h+NF81qBEZ9FkFHnQZBEj7vT1syF/n
	 9OHX8dEPVsZnjDxr/7wfsPYjKBp2ZBGon2rqkWMvO5N4t26Hjk/hpSRLW4ha6lXtyLfJH
	 X3eQYef36He/l+brtfczraF6zem8j4Sp/VXIrSj/Lz6eroMF9750X+TSlBVvH/RZKZ5YL
	 KuBzl/mp0wJCLHs3tpCWs4zKfpbLEHPtzywBi2VfcsEuFUKrctjnPdiL82LYxNBQqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQOgc1eA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF55606A32D;
	Fri,  4 Dec 2026 12:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQOgc1eA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72811F000C2;
	Fri,  4 Dec 2026 12:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385718;
	bh=yhBqLlJthN6dcUMzs6pJU4LqMI6uv2ildnHmiQvNI2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nQOgc1eAl54BVNRiC+DR+fUkF3YcEDajX7U0aR5KU2fgaFSE9AZQr7Jx/CxUeQcvo
	 7GF8OobxvPrgu/SU2uD1a5SWaOjZG5Cn64/vCg7Mmn4IeCKafi+AbGDt0jGznnTG/X
	 WbUT0RZQ3JykGZFxwfkVMd6ae4zb/t4k3PIozOaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 6.6 0664/1167] w1: netlink: drop the slave after the bus is unlocked
Date: Fri,  4 Dec 2026 19:01:31 +0900
Message-ID: <20261204100719.352216596@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 847fa880a3e1b2fdbbf72d89e830566108457637 upstream.

w1_process_cb() executes the commands of a netlink message with bus_mutex
held, and drops the reference to the slave which the message was
addressed to before it unlocks the mutex.  If the slave has been detached
in the meantime, this is the last reference, and w1_unref_slave() tears
the slave down on the spot.  That waits

- in device_unregister(), for the sysfs callbacks of the slave which are
  running, and

- in w1_therm_remove_slave(), for the readers which have taken a
  reference to the family data,

and both kinds take bus_mutex to talk to the slave.  Whoever is waiting
for the mutex at that moment is never going to finish, and neither is the
thread of the bus master.

Unlock the bus first.  The reference keeps the slave, and with it the
master, alive until then.

Fixes: d3a8a9dbb903 ("w1: hold bus_mutex in netlink and search")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261027-llm-char-misc-w1-v1-6-d2e6bfafb6a4@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/w1/w1_netlink.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/w1/w1_netlink.c
+++ b/drivers/w1/w1_netlink.c
@@ -480,15 +480,17 @@ static void w1_process_cb(struct w1_mast
 	if (!cmd || err)
 		w1_netlink_queue_status(node->block, node->msg, cmd, err);
 
+	dev->priv = NULL;
+	mutex_unlock(&dev->bus_mutex);
+
 	/* ref taken in w1_search_slave or w1_search_master_id when building
-	 * the block
+	 * the block.  If it is the last one, the slave is removed, which waits
+	 * for users of the bus.
 	 */
 	if (sl)
 		w1_unref_slave(sl);
 	else
 		atomic_dec(&dev->refcnt);
-	dev->priv = NULL;
-	mutex_unlock(&dev->bus_mutex);
 
 	mutex_lock(&dev->list_mutex);
 	list_del(&async_cmd->async_entry);


