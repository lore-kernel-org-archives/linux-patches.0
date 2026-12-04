Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388043;
	b=3uU/Z25nwL/e8LhlP9Dl0RKUCYWb3n1dCYbHNSdpRk+si5NLlmv1UyohZb/sGqpYok68
	 xmdND7gaQL6SEm2/PJDbA++W1bdp0HMrZVLsfXWqEKcgaBX/61y60xzNcW8cSLm5/Z4kf
	 uwnma2geEUtZrFSVBz38Mah0+wAbXKahFhuhHH+0PAmbEDTnJ9n/xCqCtZEFm63w5cv4r
	 ytMdqj0bGOOh+TUvjYYAWjoBVc3gNYyBOW0gXuBdJtdQgxbs4u5n/mKCpqGjS/Suu0Meq
	 +Ap/50qbgYjLwLe6uB8doE81rElwJWrN4NBdSgOLuUqIC3EhNJ48ugpCyh8BHr/f9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INv84PD6i4eK89aa42FuW9hY7L+mOE65E2RmMfVElw0=;
	b=Sgz9cS4tK3Tb8CK81s1GjDwWKZh+3iF0+jdQJcCMEO13zWAR7v5We09n+trAy8xsEqd2
	 wzBZaotfov9JUDBeOGg7Kzc0yGg8GO0GtXeUON/k0LRgBQku4g8OhsjerzweB4drmEdo7
	 NqYe5ilsSx4aJ9eSGk2TIOwjefXbqG+n74ae5hd8ybSFmjz9Or0Gu8aQ+Myj6LQyU9AKa
	 p+lKkYONtCESWcPxskD6NL89Ibsk0DXgSqMDPqghvmVcGQy0JSKNDhfivCh4K0B4DXCzS
	 ebKqInf3wOiedHNhmktVTdzKqPjJ0Xr/zQ11OfNYy7qb0bPGEWwvN6jMz+6niDauKvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P7H1myE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A61606A330;
	Fri,  4 Dec 2026 12:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P7H1myE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4BC1F0092C;
	Fri,  4 Dec 2026 12:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388043;
	bh=INv84PD6i4eK89aa42FuW9hY7L+mOE65E2RmMfVElw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P7H1myE9g5UcmDhT4Xyu8+o31jb1mfc4zDhcp91kJ8r3pJCc8qL1t5iMTejhoBXej
	 JWPNnfm0M44LF7TfeYtujcMWEfcWMLX/jywdfX1RMytmVwRh9InWx7HZFfmt5nQr5l
	 UZbotPf+ZjyxjA4cFNNSOyg2Cgagua1bE0K/LHfg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0463/1059] PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)
Date: Fri,  4 Dec 2026 18:59:54 +0900
Message-ID: <20261204100656.262579442@linuxfoundation.org>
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

From: Brian Norris <briannorris@chromium.org>

[ Upstream commit bd56424ce808fb1f92a4dc5bdeedc45b85c5d6cd ]

Commit be5755f023e7 ("PM: runtime: Only queue an idle check for
RPM-linked suppliers") was incomplete. There are two other cases where
we perform idle checks on non-DL_FLAG_PM_RUNTIME suppliers -- in
pm_runtime_set_suspended(), and in cases where we failed to resume
suppliers.

Fixes: be5755f023e7 ("PM: runtime: Only queue an idle check for RPM-linked suppliers")
Fixes: 5244f5e2d801 ("PM: runtime: Defer suspending suppliers")
Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261103141442.v2.1.If69ddc515c2e9fd4338441e87688b9d690d2ef36@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
[ sashal: Replaced device_link_test(link, DL_FLAG_PM_RUNTIME) with a direct link->flags & DL_FLAG_PM_RUNTIME test, since device_link_test() doesn't exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/power/runtime.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 24348c597b218..ce9703b93fdf6 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -332,6 +332,9 @@ static void __rpm_put_suppliers(struct device *dev, bool try_to_suspend)
 
 	list_for_each_entry_rcu(link, &dev->links.suppliers, c_node,
 				device_links_read_lock_held()) {
+		if (!(link->flags & DL_FLAG_PM_RUNTIME))
+			continue;
+
 		pm_runtime_release_supplier(link);
 		if (try_to_suspend)
 			pm_request_idle(link->supplier);
-- 
2.53.0



