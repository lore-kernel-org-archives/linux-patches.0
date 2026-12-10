Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913746;
	b=IEj8JygEb5+7uEzxW4nRq5tq/el4CmxTbof2PY9thWCgs+eFbzQp7pIlUHmyemLUjRUr
	 2SCjNi8ZUkYSHGv6vtAw+oTkIMpzV+PQ5mMadVz/2ZB9PhRhnEZ2icqLBAFt7Z54T1z6x
	 xM8ctYFfCyK6X6MvmYA56yYu76W57LxzLH7zOTER0h50KO6LkTKW1BQS4gEu/HhsVGH8S
	 k38PTTKcDX0g3UFfcR0yW9DMX2CBFPJA09GumbF9l32iJbaon2foHLUkoSTsIa7v4zUyy
	 tPIN/LFJCJwHAa5HtxtZ40vFUYEr1Tje+W9xf8aCA2FgxHRLZxKUfPra4byq6ZnUFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzCHJc82Gn+fBHGSMUDUaM+PUhJDs12eIY3J0fjsiQw=;
	b=14SdGw1Nkg+OgLjY5hsVy+AQajrxE3vxmjqyniPLW2Hgrjga8zp5nCOMMpBnaitaySCu
	 KapPtQvVg4aQ5Vp3I5f7+mpmI7oe1fMfCUzdfw78l76dfn8ElQtTrIglxxGx2x4erMY26
	 u33BZ66ug2CFLKK1tqIU6zGQ0em3vDgbvaDIPoin9+1Nbz6Bj+wI6xDnZ3FX0X7A4pRwM
	 ujCPd3HuSHyOJpIQYINbiZPce/tisqodIZJh8S1UnY4ELHNlmlHOhk22rUjLtvWOLf5eQ
	 Cy7cvbjpF05gUsujBU8zVb9o3kO0baotwHmTfFLc3G772wEgKhFS/oqIOoiUc7rRSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bSzMdpv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCCF606A31A;
	Thu, 10 Dec 2026 14:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bSzMdpv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E492B1F00A04;
	Thu, 10 Dec 2026 14:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913746;
	bh=AzCHJc82Gn+fBHGSMUDUaM+PUhJDs12eIY3J0fjsiQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSzMdpv2kdq4NaAPzrwsoXFxrRw9TmAhY0CuNodJD4Wgv9uLYnwnRWin6oucdCT75
	 SYnU7VSngN8gSu7D62YWjjfNaOZzmlcIvL5P+clUmzDZM/dhnfm6Zc5bGPzwWVIcJi
	 HEKHbZGyFfnZ0gKXcM9vQRVUbDaoPG6oqwYIN4Vo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 014/592] cpufreq: Consolidate some code in cpufreq_online()
Date: Thu, 10 Dec 2026 14:31:25 +0100
Message-ID: <20261210134032.655131366@linuxfoundation.org>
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

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit 387b51709db546033cf9a940860b6614a5cda5b6 ]

Notice that the policy->cpu update in cpufreq_policy_alloc() can be
moved to cpufreq_online() and then it can be carried out under the
policy rwsem, along with the clearing of policy->governor (unnecessary
in the "new policy" code branch, but also not harmful).  If this is
done, the bottom parts of the "if (policy)" branches become identical
and they can be collapsed and moved below the conditional.

Modify the code accordingly which makes it somewhat easier to follow.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Sudeep Holla <sudeep.holla@arm.com>
Tested-by: Sudeep Holla <sudeep.holla@arm.com>
Link: https://patch.msgid.link/13741234.uLZWGnKmhe@rjwysocki.net
Stable-dep-of: c5bdb8757372 ("cpufreq: Skip inactive policies in cpufreq_driver_target()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index a0b603d1e52b7..79a2bbda0d944 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -1311,7 +1311,6 @@ static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
 	init_waitqueue_head(&policy->transition_wait);
 	INIT_WORK(&policy->update, handle_update);
 
-	policy->cpu = cpu;
 	return policy;
 
 err_min_qos_notifier:
@@ -1399,17 +1398,18 @@ static int cpufreq_online(unsigned int cpu)
 
 		/* This is the only online CPU for the policy.  Start over. */
 		new_policy = false;
-		down_write(&policy->rwsem);
-		policy->cpu = cpu;
-		policy->governor = NULL;
 	} else {
 		new_policy = true;
 		policy = cpufreq_policy_alloc(cpu);
 		if (!policy)
 			return -ENOMEM;
-		down_write(&policy->rwsem);
 	}
 
+	down_write(&policy->rwsem);
+
+	policy->cpu = cpu;
+	policy->governor = NULL;
+
 	if (!new_policy && cpufreq_driver->online) {
 		/* Recover policy->cpus using related_cpus */
 		cpumask_copy(policy->cpus, policy->related_cpus);
-- 
2.53.0



