Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386837;
	b=5GUooSZswNdzaM4IRi5/nenlhJcP9HBHXHaJA3UP+FRsm9QwUKxOMrh0YzNb4m3kNgA7
	 FUsbz7IhMfLWLHqnWitLj0+EvIXwekyAeVUytHjQOqpJakJLA0X20fQlevRO175bJ+5/b
	 Ox77wc+wCw4JlTze4gmX/MA5xF1D5hna3VdIk9b+OYpUluu0QgzaiVopDSeGIbKFolcTS
	 iqsvI2Tv/3CkK+c6teuIEilRuaNcI12FUyTjN76IpiQWhfba5x1ywlyJuVCicYWbUx6dE
	 3eaWSs5rSbitZf07t2ZqufYmi7Vohv4nXbt6u6ztkPWBJIpLLcrLFbB2k0MnGk77oAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=myQRIHvCbh3dkWBGK+G5g+M2tqAEYk6TfJHd4aTB0+s=;
	b=qp/XyhGN4RHuSfmBhXXSUQI7FtVMBg4a+yD0dCTXPBcFLDtW9TDBZ04c2Z1D1ZXajucm
	 Hgdk9ntJkBg9STauuu1yVV0qs4/XpDTxhLUTAzouOp0vh1jFru2WQL8zPRzAkh0F3lvXN
	 L4N3eN3o35TVvIsP7Z4tPm1FZtW7t5eQoepIPqaRuvdG81+VB0az3th4qDnZnfnPZofNg
	 Tbx/68RvWss+tUlmzemD3QRtKwwI4mT/kswdx91CJM6YsjAAssXNAST8NgU0OMq6/Cay7
	 Ua/EowwBLQZOPMbX9M1E2H0HxRpmciCedzs/PKBYgK+F4hTokvSC2hJacPgHPRCAjIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CehKVSuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69D5606A32C;
	Fri,  4 Dec 2026 12:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CehKVSuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B521F00A08;
	Fri,  4 Dec 2026 12:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386837;
	bh=myQRIHvCbh3dkWBGK+G5g+M2tqAEYk6TfJHd4aTB0+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CehKVSuRcx5ccNnahzxbmCb6jVgPYYdID4SASoz3QHr+0JyEnQkH6Bsgoh7381FeB
	 K+onjmpftbiHWDfxDGyoh95Ve8ZC+NP82lLwFRTYaA4MJT99JVkPd5qHgQXXZOIpK2
	 g92dvYr+DNptZTX4923oPOlL2QG3oEfRMvuQMtkM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+051024d603432b4ab395@syzkaller.appspotmail.com,
	Hillf Danton <hdanton@sina.com>,
	Biren Pandya <birenpandya@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1135/1167] media: cec: disable delayed work before freeing an interrupted transmit
Date: Fri,  4 Dec 2026 19:09:22 +0900
Message-ID: <20261204100731.750696384@linuxfoundation.org>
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

From: Biren Pandya <birenpandya@gmail.com>

commit 0fbd5c2327020858c45b2d1c65775d64cdeca523 upstream.

cec_transmit_msg_fh() drops adap->lock to wait for a blocking transmit in
wait_for_completion_killable(). If that wait is interrupted by a signal,
cancel_delayed_work_sync() can run before the CEC kthread arms the reply
timeout via schedule_delayed_work(&data->work) in cec_transmit_done_ts().
The work is then armed after the cancel, and the data is freed with its
delayed_work still pending:

  ODEBUG: free active (active state 0) object: ... hint: cec_wait_timeout

Use disable_delayed_work_sync(): it cancels the work and disables it, so
the later schedule_delayed_work() becomes a no-op and the work cannot be
re-armed. The data is freed right after, so it need not be re-enabled.

Fixes: 490d84f6d73c ("media: cec: forgot to cancel delayed work")
Reported-by: syzbot+051024d603432b4ab395@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=051024d603432b4ab395
Suggested-by: Hillf Danton <hdanton@sina.com>
Cc: stable@vger.kernel.org
Signed-off-by: Biren Pandya <birenpandya@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[ adapted to 6.6.y: detach blocked transmit before draining timeout ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/cec/core/cec-adap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c b/drivers/media/cec/core/cec-adap.c
index 6bd1dbf0e24af..863fd200e4cdb 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -919,7 +919,6 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
 	 */
 	mutex_unlock(&adap->lock);
 	err = wait_for_completion_killable(&data->c);
-	cancel_delayed_work_sync(&data->work);
 	mutex_lock(&adap->lock);
 
 	if (err)
@@ -936,9 +935,12 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
 	/* The transmit completed (possibly with an error) */
 	*msg = data->msg;
 	if (WARN_ON(!list_empty(&data->list)))
-		list_del(&data->list);
+		list_del_init(&data->list);
 	if (WARN_ON(!list_empty(&data->xfer_list)))
-		list_del(&data->xfer_list);
+		list_del_init(&data->xfer_list);
+	mutex_unlock(&adap->lock);
+	cancel_delayed_work_sync(&data->work);
+	mutex_lock(&adap->lock);
 	kfree(data);
 	return 0;
 }
@@ -1211,7 +1213,7 @@ void cec_received_msg_ts(struct cec_adapter *adap,
 			list_del_init(&data->list);
 
 			/* Cancel the pending timeout work */
-			if (!cancel_delayed_work(&data->work)) {
+			if (!cancel_delayed_work(&data->work) && !data->blocking) {
 				mutex_unlock(&adap->lock);
 				cancel_delayed_work_sync(&data->work);
 				mutex_lock(&adap->lock);
-- 
2.53.0



