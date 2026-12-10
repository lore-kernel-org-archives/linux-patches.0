Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913663;
	b=h8vGONxIm8897OEQ9g2I2IZ/AfPpur0zJm8yQ9SaW+hWTxxxqcaZVD2TIPAHCDuPNK1r
	 15OzBIV6wYcNOdjMzFhEarBQNVSFy+BRTuIOuBhRpCkaIxKfjviGyQ8GyRQE8tYXhrIN2
	 1HfvUQnRCAWZwXR6qGCNtNl0U6aLIWCVHybyRE2af8FqGdxJffRp9O4GmxdrKiPbmcUJz
	 nWG6anemFJ6CqDlpJGazH+ByyPzo+dJuCspwLbw8nqCRgRFMJdSDHLRrGTqjWuSorJjm0
	 aJ2PGEzwdhufGiW/uaKpmDBn0QjY2oJJ+cECZ7yIkigQZDsKOgFbvg5dSQIdSYoNWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0eKszrZHqXsT/13jHOegN9hpAXJocSIrSXHwRMoRWo=;
	b=yex1QJeGwbR2jYuGT2YCph/Ss74R75jHv9JKmU8/iVvuvZzUeZwcnQ4RYtRd0uXNG8jH
	 gf8KG1508+Yb0uIn0CozVtW6nMZwyV8fhC+2PzgUyIwfQ+Ry74zODf2pSqHFnWWSjdXek
	 zgCoM3F9kWL5ngAVeeNQ38UlrlwOwttquz4thscHVdpMRTKccNOcrzRUgMHgEnooXLUnu
	 Oey0oaVV+9jg/lpZwOzWVNryxhVoBnyg5s4tPpVOJvJx78YLCbCVJ+AzQgPTogNLrg+p8
	 GDJ/GjfQQIvpmi36K8lHglnxfSsP+ojVqIl8chGnzzdNvYk/zzSzIThnF8VWZxXmpCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ocwsTnuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25B5606A31A;
	Thu, 10 Dec 2026 14:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ocwsTnuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0E41F0092B;
	Thu, 10 Dec 2026 14:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913663;
	bh=h0eKszrZHqXsT/13jHOegN9hpAXJocSIrSXHwRMoRWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ocwsTnuUupOR9pdDpcr1Dwn8QIFup0b9vrVDQYVd7r+7f7xizj4YgC+fNEK4g0hh4
	 IdKP96PGFs9kE5rqFC+4MGsbwrnKv03UiZV57IXYtGIRMKkdXjGJ2+uxyN0ZoCzkr7
	 +eS2ro7A6XWw5ZHJX7c3Lh9NZNqY6r3bMArMhd0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 560/588] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Thu, 10 Dec 2026 14:40:32 +0100
Message-ID: <20261210134046.103325381@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yao Zi <me@ziyao.cc>

commit c671660ea0afeada9b6694a5a25a276bbb81e2dc upstream.

Since pd->num_clks represents the number of clocks described in
devicetree, invoking clk_bulk_put() with it will put invalid pointers
when some clocks cannot be obtained, triggering a warning in CCF like,

  WARNING: drivers/clk/clk.c:4844 at __clk_put+0xf8/0x12c, CPU#0: swapper/0/1
  Call trace:
    __clk_put+0xf8/0x12c (P)
    clk_put+0x10/0x20
    clk_bulk_put+0x38/0x60
    rockchip_pm_add_one_domain+0x2b0/0x468
    rockchip_pm_domain_probe+0xd4/0x2f0
    platform_probe+0x80/0xac
    ...

Invoke clk_bulk_put() with the counter used in the loop of obtaining
clocks instead.

Fixes: d8b384777066 ("pmdomain: rockchip: fix clock leak on domain probe failure")
Cc: stable@vger.kernel.org
Signed-off-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/rockchip/pm-domains.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -900,7 +900,7 @@ static int rockchip_pm_add_one_domain(st
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 


