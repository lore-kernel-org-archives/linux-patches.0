Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917855;
	b=ArRpvIxm1mMBiMkc/thbR2yDXCivrdE5vBCPh7NliwBlocp9Obdo+33RhGIZ0Cd2XQGb
	 TpIyG+oM9iSmVk9uzz/ode/7G63fhowxJZgbhS3wYadJA/3blieNOnZsRNWduTTwnVzYo
	 4C9xWWmNUVtXy2/NgT/fFzyAkvPHHPm5vIp5d6pZ4ADvJsb+pFjzEH1ko5F+uPy1LcaEi
	 PO1rtEKND7dzaW+VGOx10grj6KfZ/kary16riVDb3GzGfr0HqerpKjFZVSpJ5nrtTxtTT
	 yUTyUfnlgRd33jR0eMc5bOZBVKCwyTBgFrnxhOIsT5odfmRhX/nh7WQTI5OYcjXUmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4DEwhOuUHSbBuja8EUFnAYJr6Rdcgs3rpvwqXC+yP0=;
	b=eiWZ4oSOaXgrixoPek/4fP0msaUo3qY6HszMt15lU/ghCo+/gWR/bpLJL8Q6XekjwbB+
	 SpIdIxtbm3AqGdKkHLgPCleRI2cgwed+VavlnKGpZMhWv6P1W6gx09m8o15Q2qPoqwcIt
	 z/fWziw9tFldtyyFXTM4SxD0pg6zWpYuzFmv50K/9UnKADMqim3VlrlZhEiDzo1T4tat9
	 zMHmikSC8w+L7NOke2dt0sHxV8oduCE7/01xXvwHirRKwGjBKa2pG+UB/eBjlaJqGwQvR
	 UjhnRAE/aPSBKlk65QTKI8Ff36QkQDJgS/8KFTY6Hj6ekebFPtynyCoMCE5IjMuFilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sA8eWV8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1729606A325;
	Thu, 10 Dec 2026 15:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sA8eWV8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302B61F00936;
	Thu, 10 Dec 2026 15:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917855;
	bh=t4DEwhOuUHSbBuja8EUFnAYJr6Rdcgs3rpvwqXC+yP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sA8eWV8ocg3Dx0cpvLRo/v3GgaW5WoMVHBho0bPKDWnOHgY6rj++mAflPCLWL82Si
	 QHcaNNIdCpt2kmPFhTl65acjoas89DirYnEmDWOoiu3qWiHB3hNQrMbgjwy54wXaEt
	 NrhwtvkFPVNllcVUM++0bFLdz5p7l3oQw3O152x0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 378/443] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Thu, 10 Dec 2026 14:39:41 +0100
Message-ID: <20261210134030.139818785@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

During a non-MLO to MLO transition, the published link 0 replaces the
deflink, so existing link 0 users can acquire the new container. Readers
such as ieee80211_csa_finish() and
ieee80211_obss_color_collision_notify() can also queue work embedded in
the link. If they queue after ieee80211_link_stop() cancels that work,
it remains queued when the container is freed.

Wait for RCU readers after restoring the old pointers and before
stopping the new links, so their work is queued before it is cancelled.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261026152654.80697-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[Zhao: Backport to 6.1.y, which lacks the later per-link rollback
cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear down new
links on vif update error path"). Wait after restoring the old pointers
and before freeing the new links. On this branch, the CSA and OBSS
completion paths queue work on deflink.]
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index 271bbb05bfde9..ff7232cc57ca9 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -263,6 +263,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;
-- 
2.53.0



