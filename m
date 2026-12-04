Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388259;
	b=oFFbVQ1ZdAW+i6r5O6dKnYdPwJiOybz9QcAO23AonTafvMFarOUeerY/DqCK30iDBuT7
	 d8O7Dz5XQZv0gu7jMVhLlDstJIsQQhIJCNcoCEQiCoRFl9j9yA5kKLM519L0z89TeX8A+
	 FHptIG2vMUqCRGpoEBGB1a/rxylj59gkxsWlv3fShJN6wQ5s72qypnz4UIKiTEjslXSnS
	 7AFH+lZRR8nGJDazv2O/v/j5OMd5dAZLCxuM6RneXqmb3agIRnG1oOwtwYHFdW3lOecFZ
	 rk4WoXuADynCjOKhGXLid6Kb+fRGEmCYXh0TCJpfn6B16IU/yHORiBKmvMSnlc9ig2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cI8RuqJJI+5bdK9sd+6g7PvzD3sqcnVT9Nry7b6+uR4=;
	b=sC7FjnBnH9wTGxPP6l0Io2QmAg6Lfr/AkV13+9c01nzBfYXq7ArGoXeeTkGbGJvDnvZo
	 yq7Tk+hXAwq6zooD85ArBDZlwx5AyX5Vp77C6anDZGG0GOqQMrVS+kkrRk6O1lqdmxqAk
	 al7o9IcQUgjRhxrCeowHtVD2jhGMTETlL1jslD99TNUBc6zlswct/qsccwzyGFA6UeEaT
	 1jlOvRHe9uXB6fQZU0O87pScD3YW/t0NQoMaI0Tvs/ugtZBMVkFMgCq9lEIFxFUuDY+kL
	 Z53OTSf0Ns5u1hne41//tvy6xXfDOtWwVARdrfxAl18Q0OQXOeFERxsylkO8S4y0FHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JB4SNhu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51448606A322;
	Fri,  4 Dec 2026 12:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JB4SNhu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C2B1F00897;
	Fri,  4 Dec 2026 12:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388259;
	bh=cI8RuqJJI+5bdK9sd+6g7PvzD3sqcnVT9Nry7b6+uR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JB4SNhu1t8rX18PSo1yC2eCfonyjdFAHZwvzzvKHkbGM1NDr3MO/n+lsDYp50qGTF
	 XerKlg0ixuYT7gXZZLu8GPwYU4B8PJNoiIVzfT7Kbf2KbC0NVvQZ7yhXB7Kl6EZiNx
	 S/f0OKZUgmMj1CTGNUGbjA8atXzTJarZV0xufcqY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 0547/1059] wifi: mac80211: recheck the IBSS station limit before insertion
Date: Fri,  4 Dec 2026 19:01:18 +0900
Message-ID: <20261204100658.366323703@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit f7670bcdf650b37551a9c5d084521f877d939f11 upstream.

Frames from successive unknown IBSS peers can make the deferred worker
install more than 128 stations.

The receive path checks local->num_sta before allocating each station,
but pending stations are not included in that count. Several allocations
can therefore pass before the worker inserts any of them, and the worker
then drains the list without rechecking the limit.

Recheck the installed-station limit in the worker under the wiphy mutex
and free entries that no longer fit.

LLM assistance was used to find the bug and review.

Fixes: 8bf11d8d0811 ("mac80211: delay IBSS station insertion")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261028142235.15428-2-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/ibss.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -1695,8 +1695,12 @@ void ieee80211_ibss_work(struct ieee8021
 		list_del(&sta->list);
 		spin_unlock_bh(&ifibss->incomplete_lock);
 
-		ieee80211_ibss_finish_sta(sta);
-		rcu_read_unlock();
+		if (sdata->local->num_sta >= IEEE80211_IBSS_MAX_STA_ENTRIES) {
+			sta_info_free(sdata->local, sta);
+		} else {
+			ieee80211_ibss_finish_sta(sta);
+			rcu_read_unlock();
+		}
 		spin_lock_bh(&ifibss->incomplete_lock);
 	}
 	spin_unlock_bh(&ifibss->incomplete_lock);


