Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917744;
	b=NBYtBk2xqgwLaEz6ZaifNoxy/4AbnYlFGHlAWLLhVozSID7TgqVSqkmZx9/i1xHKup+R
	 2L77BQu3PKTQhn9v+OSrPgDWNIFgc/0PS/eKdjsj+D31l29eoPULOpaptiMa1VdtM9ir7
	 rRjmp9JtC9JO5gFZi5LwuLLhWsv7do8TC5D2OOaophQ1FIw6EvCDi+QBtvCnh6wIo4NXl
	 M9wMizRtMGY+/Z0NfzB99KsBgzUaDmgxXJyqhjFBpUFJ3aE8pNLsxnfmMG6XkJBHoDqGm
	 XsCiERMYkj5ED72qc/Yp7qv73wT+5f7n8OUdZ/UN09aPospQaJ8kKNmpw+w0IUy6+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DfGtfsNG9bC7GA2bvXxta2k/UyZG0nzcuPkrUqzQ0Cc=;
	b=c9i50XcNDKmfXWrJ/r3GAv5pZyuvUl0jErGKdJP/+BsvmPISCYV9DAs5sX6C1ryitHmG
	 RGofKZk6TuuzrYD+JldUNzVApt6JC+dGRV6n0OtMlxNPQKAgV41fLLQcnOljllJTF6ohD
	 gKQtUhV8m44YsCHItrKiS8reOVybxJjltKaaItLt1lwZ4QRAVHHVUdwcASab/TIVlWMJ3
	 iJZmbMBf2FFJsuATWUac3/8RdPnREcJAlKLPfv7+XQ1cwPkjRByU26gGR1NQPbcNheD+S
	 41mNugE4Ej5XoUzBNBC/WwXSesBSthDGWtaaigwFLeZpXD76QH9I8DW/gCftXkDT8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VXvOEW/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B8A606A31A;
	Thu, 10 Dec 2026 15:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VXvOEW/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180791F00936;
	Thu, 10 Dec 2026 15:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917743;
	bh=DfGtfsNG9bC7GA2bvXxta2k/UyZG0nzcuPkrUqzQ0Cc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXvOEW/UOtpalrV+NJmHONu+83hdUxcbbY3uhTQX4wlw/YA52lFyupu8E1noH1Img
	 69mmFEIXep1TsdnvGuU+BgOK7qYx6Yhn/ExGf6Opt70e89i4CSQTfpY7tbhSOFEmk2
	 U7zomrxf3oQEZLB4YqKFkGOhbfn8B34f/IPu2BsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luka Gejak <luka.gejak@linux.dev>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 338/443] wifi: mac80211: abort chanswitch when leaving an IBSS
Date: Thu, 10 Dec 2026 14:39:01 +0100
Message-ID: <20261210134029.090457780@linuxfoundation.org>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 12f97c692dcbce088554a5530c79c55174ccee1a ]

ieee80211_ibss_disconnect() leaves CSA active, as ieee80211_stop_mesh()
did until commit ac7472a24bd4 ("wifi: mac80211: abort chanswitch when
leaving a mesh"). An IBSS left during its countdown and joined again
refuses every new channel switch with -EBUSY.

Abort the channel switch the same way.

Fixes: cd7760e62c2a ("mac80211: add support for CSA in IBSS mode")
Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-wireless/796598480d47c5bf474d11828769e864b8209558@linux.dev/
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20261025193615.1123718-1-mehmet.fide@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ sashal: Replaced ieee80211_vif_unblock_queues_csa() with a reference-counted queue wake guarded by csa_block_tx under local->mtx. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/ibss.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 8dee2696854a8..33b29dd416f50 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -693,6 +693,16 @@ static void ieee80211_ibss_disconnect(struct ieee80211_sub_if_data *sdata)
 	ifibss->state = IEEE80211_IBSS_MLME_SEARCH;
 
 	netif_carrier_off(sdata->dev);
+
+	mutex_lock(&local->mtx);
+	sdata->vif.bss_conf.csa_active = false;
+	if (sdata->deflink.csa_block_tx) {
+		ieee80211_wake_vif_queues(local, sdata,
+					  IEEE80211_QUEUE_STOP_REASON_CSA);
+		sdata->deflink.csa_block_tx = false;
+	}
+	mutex_unlock(&local->mtx);
+
 	if (!sta_info_flush(sdata))
 		synchronize_net();
 
-- 
2.53.0



