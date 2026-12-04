Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385821;
	b=wqDpUrM4wcAXsBpSnXthv6fQof+P950xR9swfO4kZ8jwCvq/UcAy6bfJU3P5NGvPFAas
	 vJnPU75UPjs0jLKqVPTx4ikuKnGMmuzY2ss1e1WfmrkU41KznfrT0a7f9lKGKO3NhDjIW
	 JgZIi1xQlyk61aO6h2FAtS4ytJ9zauXIeDzskTlW/Tj+VYfJoV2EgIuI/r9UH87MrwdoL
	 bIijn6xC2roNlZh6Ldoy4bqA7xDVaefcZCRB98hL5yyJb/bBJ0FX3PNU5VGixBxHlo0Ei
	 4+LJtJ+huQpcYyVzcdsMveFmWNuWiHh4ulM79yJAWYcbnxPxYn6MsWbzdBMHuffQhXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AiGgbFWYbfjWN5O9KD45w43JwIdJ6E3MAXOhxIOoPno=;
	b=1bBoXOapoJ33nFOD77tthJLJI9occQLw9bn1yGlHfOip9UrGR1rkeCxeSBu0IO5qBAXn
	 GRHC4oOlVbPm9kpTHcP8CHd43XlC7dotZg1Ki10yCr+SvK/BA4nqCQXwmKKb0jzebMZdQ
	 gd8yLQ1IEqdXePSq2mqUF4E8HRaOF49PukmnIPtYWgt8d/HWgHkL+IV4Fs0qSnVJe0opq
	 WZfG9SbRh3ApCVY2IGqeeIguXZsAct62izc6BMFvhYi9e/oaF77rLvn0EraqIqkS9Xw4o
	 gmz3PNjeF55wf74CK8jKso/zCTrA92WbmfSqlhoQten5MOF1PFasiMNsKiGM1dNvA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NQtrdTfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20CC606A322;
	Fri,  4 Dec 2026 12:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NQtrdTfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06CE41F00933;
	Fri,  4 Dec 2026 12:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385821;
	bh=AiGgbFWYbfjWN5O9KD45w43JwIdJ6E3MAXOhxIOoPno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NQtrdTfjboDlW7PymuO74MrslH0SW6wbCgNXtJNeW63aIEmLJaWMe2V8zm3JwIQJ8
	 TbzcMsVLanQLzk87GULmgKCOZ0Ev9Dr0r2p6ruf7gAu9gUoDSQrZEhh3rkJSQVhzik
	 dmarDvIvPPlkf7aZiL5LkOiUzn+Hr1nf+f1pIToU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Loehle <christian.loehle@arm.com>,
	Pengjie Zhang <zhangpengjie2@huawei.com>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Sumit Gupta <sumitg@nvidia.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 0705/1167] cpufreq: Preserve global boost state on failed updates
Date: Fri,  4 Dec 2026 19:02:12 +0900
Message-ID: <20261204100720.432206490@linuxfoundation.org>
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

From: Christian Loehle <christian.loehle@arm.com>

commit a0cde2b601bc32b76d61e50141c619790e5e2e41 upstream.

cpufreq_boost_trigger_state() restores the opposite of the requested
state when updating policy boost state fails. For example, a failed
write of 0 when global boost is already disabled enables the global
flag without enabling any policies.

Save the original global boost state and restore it on failure.

Fixes: 121baab7b88e ("cpufreq: Force sync policy boost with global boost on sysfs update")
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Sumit Gupta <sumitg@nvidia.com>
Link: https://patch.msgid.link/20261105215223.1263415-2-christian.loehle@arm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/cpufreq.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2799,6 +2799,7 @@ static int cpufreq_boost_trigger_state(i
 {
 	struct cpufreq_policy *policy;
 	unsigned long flags;
+	bool boost_enabled;
 	int ret = 0;
 
 	guard(mutex)(&cpufreq_boost_mutex);
@@ -2809,6 +2810,7 @@ static int cpufreq_boost_trigger_state(i
 	 */
 
 	write_lock_irqsave(&cpufreq_driver_lock, flags);
+	boost_enabled = cpufreq_driver->boost_enabled;
 	cpufreq_driver->boost_enabled = state;
 	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
 
@@ -2829,7 +2831,7 @@ err_reset_state:
 	cpus_read_unlock();
 
 	write_lock_irqsave(&cpufreq_driver_lock, flags);
-	cpufreq_driver->boost_enabled = !state;
+	cpufreq_driver->boost_enabled = boost_enabled;
 	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
 
 	pr_err("%s: Cannot %s BOOST\n",


