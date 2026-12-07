Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.15
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654669;
	b=tJlcG4PMsdAByC3F2a7Ljl64LSi/CONWreWstg9JJ9ReHmj2net4uzZ4uIv7e3xNqjgZ
	 tLJ5fTPe/tNBN2Id5MMqIARXTUBU7yjZ1ilqLW/2/JDwf1gh/NM9hxfQUIq68ghQaTl52
	 y+F7NU1Nfvap/5eSzRCzdcQs+EkQse/Z/qms3nqdzKCSlWN0il86MNpAAcERN82hLvbW+
	 kTthMFZ5B5LnuVh92xEeft5FVEJnijyJfsCElr35gRjLVkJiW+fjIgo7NbbsOzzrDmPf+
	 eSL8IENjmfHtffa4/LhUQ/KVNUSMQw1ozyQ2Z0iMRhtfGygs3YK3jDmEa+OrFL+AF1Q==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654669;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
	b=5dwiB39GzlwEWS+iZSgM3tU4LtQzYB3snx41IXHD2T5ulST7EwvhoFgrxRbeEN+K6AoX
	 efbJZiiwZDKFPsXGjPYJfJVkk28eo2+lndCI8jAS99x4RmoQauIKu7zFGHQ5SVrweoqkv
	 0SLmfk6O8qsg3wNtgsgborzLh8/2EitjHELb5z0bUKkQqndfUjcskWpXdzWAqkEWdMNXU
	 +ublGxCKQX5waKBnmSGSyMevVqoHmrTq7hnv++NHXECZuZiEK2d0QtL+pkuqdb/yRimoA
	 OYzBr7MuA93CbC5U0EwYcVzJbU8wyWgJGIlAzAgKdzku4vmBjrLrE4hoAFWJPRuNlSQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.15
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011015.outbound.protection.outlook.com [40.107.130.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403A1606A31D;
	Mon,  7 Dec 2026 14:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=uH7hqkcfwcgV1J8YkMKQs/S1X0cSI/jIkcXmEwlYuzteguLTbq1Cjh4GjLjKn455SI3e1knNQuIZuMbhqSsnYmOOMzmI1Vx+NmssmlwNiB1wo9m4eTD5HterhhNvIwEldUznBEvNXHU0/QTF4r1MfqldvWlhC89su5y1cCTefP2lCva+CPebDPO4LhvzUTYpnfQX6R4X/C9jdcTotwYm4byCRoRVlNTwGKYojfBXSrFwI5eHjXXD4Z2oD74tPXNlun27yd3FPdC+u2b/BFI7yvcag3zeJ6r+aSZ33hfrd9WKI0UQQ6sOzhoVCVMOf7tDKSAQVdYbRTd5Pyy5eVD4Kg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=JGsdKEMpkRLC2avyVKW3623O+7mhMC1GKpEePAExbB3rR5w/SUI5GyJ2KFEBjdakSPUrmMtLMTZf3rfLxEMgGOUdXe4f3iL3ICB/wJ7CT1y43/gg0LQwlwS1xd2EtNVWUchtQIFfydyzhcb7YdUylCNie/I0ZTJ8F0cDCx/WDXDlmOQoLsJojMuH67wda8KizyTe0rHY5TWcc9xTLPktmWRX8u46lljsxknsGezq2uR6gY8bNVyaXNF1hghkRYYKCaIBnp+9VOOmjFB7VacfyUYeErYnnLHzno6BryNVfaqiB7OeCb4AzUt3mTHoDrg+FPM23AeC3dUvSO8Tz9fT/A==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=MAMGm3VU503ySwKrOe9i/LK7uoPVMWgPGAeUSQxgkuij7imo9NpPytCUtf+mDWyieN/fiJkRGhRPjKdnMT9TZ2GLDRRUXgo9aXz8NadvDxOLP2YIuLvzwvyeIIokMmNTVEIOAdRyh6R+UTKC0RyxDE0ULj1SeMfuHPPvhKpEC5g=
Received: from MI1PEPF000015BF.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::64a)
 by MI9PR08MB881213.eurprd08.prod.outlook.com (2603:10a6:290:bd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:44:21 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com (2603:10a6:298:1::49)
 by MI1PEPF000015BF.outlook.office365.com (2603:10a6:298:1::64a) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.15 via Frontend Transport; Mon, 7 Dec 2026 14:44:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 14:44:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KhFDn982sUynFXNWpwxai7u7uAyaH2vnpylP7jNUAswulqukePw2EpLZTzTjSzsYCQyZUFjxez/Ps2ROhK8T9CmeVJDjUH/de7b/SY7/fQ/KY1hTafAWSh9TtVRrrEo6FpxWlwDC/nLBU43FLvnXBcVsyvv3U9HhFfGaqhZZTo2o3RBEDhQnp9J3VWcuaNtmfwnvmNAgVAhy9aNCl7Szlj2GVIoHZ4+ZTNGaf3EUSd1T4RlA9D6tSCdk57cyUQ6JHkb6uXeUrrAbUQsSDpkLzNW9BDPzFtw4RIvVgLV9lYLArZbOzoWlsE0K5Xa/d6vi79hoNb484wxyepqnxXooGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=sjbqQb7oJqKPNSVnVLwpx/A3t+j4eO0UjDq1C+8MxKMUZVwzg6v20N5aiG/MtjCsb8oJVVCRkqy0DzF/wqAqrT0cdLDM+TMu77qDluazIyk/DfcpxkuPGjbJuo6RpbRR2gEjzH2sE64bLO7qFkRTNjlUEq3bnXKrTDuoTnNYS8qor1msB4/MSqMBfuvQYb5ELXmO+9al4IJ9NcV5mpJ+1VRrwpMvfME3MuH04h3ii/yHWuBbLFcM54S+YftIdM2TP6Ox3/eZp42O649Xek6sjuEMtBGIyNT9Q7sZKQ3HDuyQ/qWgKjh8XRY77uLPJrKzcJBcSwN9xSYuVBkvFuOiSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=MAMGm3VU503ySwKrOe9i/LK7uoPVMWgPGAeUSQxgkuij7imo9NpPytCUtf+mDWyieN/fiJkRGhRPjKdnMT9TZ2GLDRRUXgo9aXz8NadvDxOLP2YIuLvzwvyeIIokMmNTVEIOAdRyh6R+UTKC0RyxDE0ULj1SeMfuHPPvhKpEC5g=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from DB4PR08MB9214.eurprd08.prod.outlook.com (2603:10a6:10:3fa::12)
 by FRWPR08MB11616.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 14:43:46 +0000
Received: from DB4PR08MB9214.eurprd08.prod.outlook.com
 ([fe80::92b8:ca99:9d64:9921]) by DB4PR08MB9214.eurprd08.prod.outlook.com
 ([fe80::92b8:ca99:9d64:9921%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:43:45 +0000
Message-ID: <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
Date: Mon, 7 Dec 2026 14:43:44 +0000
User-Agent: Mozilla Thunderbird
Cc: usama.anjum@arm.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>, Zi Yan <ziy@nvidia.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Samuel Holland <samuel.holland@sifive.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
To: Catalin Marinas <catalin.marinas@arm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com> <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
From: Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Language: en-US
In-Reply-To: <awB57BlYzicAJzqr@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF0002027C.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::559) To DB4PR08MB9214.eurprd08.prod.outlook.com
 (2603:10a6:10:3fa::12)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	DB4PR08MB9214:EE_|FRWPR08MB11616:EE_|MI3PEPF0000848A:EE_|MI9PR08MB881213:EE_
client-request-id: ffc00a8b-ce7a-4655-af04-8f371676c787
request-id: 76be8200-8649-4cf0-1407-08df54707edd
X-MS-Office365-Filtering-Correlation-Id: 1508f68d-a118-46ef-25b6-08df5470947c
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|8126099003|261021123027099003|261021135927099003|261021121427099003|261021130227099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022115727099003|261026121527099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 MUzWGC8eCqc4YD/Wk3dQ3XW8+UyQqOESFwURJOE07wvTL9+wI4QbkjbIEAtV/tqNWQn3wyxNjEGFhWwWUw0iJPuOPluv+lWYM+Lm0NFirOr52qCqVN5+57BIq8TFDzH8mnfTDRbRhKqeaeRtnwf2XyUE06qG/cAK6OILOyiPYEHCbBBx4L3T2UH5lFJ2HBM0cwEeojmiO0QoAB1aZTx5ZIGUlu9OKQN05k8OrogBpVx4UcoxTH64BHjiiYLYnSNWAJ6gHX4aQOl4zqzJfObAZ1e+rsMEouGpJ0NGUluW3SLe3mVcthiHokTxPr31R6nqYg0FdpdOZHZtFrAsFLIUCZg0LTmxHeW8FKItlu0YLmbmGWskf5Hx0FKnYxv8z1LaQpF+SJaMCYw1t8OjohZx4j+JhMsj69aOJIQ0mlXVxeuCjaahsZ4+CsIgH6NuCrtnKcH9301YLkXNXkh5RgjcmAhiPW/KmSxe80+ADqzpUokK+7sJ5GkyEqE662wAdN2aPJe0wyOlbAG3MyOKCadY392JZpwLdnD+RrWYBU4qFzbekMR3Ww3nUNcNCWWcU48xQopHK5gPEMI7/ue8wHuXyUi4oumT6K7DSoqPAWQuWiTjnMzXogXd3GBylTcVBGa8
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(8126099003)(261021123027099003)(261021135927099003)(261021121427099003)(261021130227099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022115727099003)(261026121527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 clc4AILc/o9glVceKSbGBW0b1qH0POkuH8BVczfjUpI5j3JSjHuMm8uAXiDYDY1dxaQrpAGmsSFRPHXsKvc+/OzwoJZ5K9qt1avFHPzWxAtPtkfoHrvzbf7BWKQ7n0beBjgc55kTiYtmpM13jsYqaBjvpCNn1YqPcNsdjezLWhLfE472lZgVdicSXuFR+M6l+Ft9xIHQX8ZGw7acoYZ1h90NohALx2iZnt3DZEfRhV5lTsiHNLl37T3pOG7JQprAmnGFwVn8MAc+Ge3HNqAGXbJJjEoTMgjhNNGJvxZ7Ar4Zy31a810SeGV+Ehv6ElZOd++xCIONOya8JLLCd/5l6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR08MB11616
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	76be8200-8649-4cf0-1407-08df54707edd
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|35042699022|1800799024|36860700016|14060799003|4143699003|11063799006|6133799003|261009223027099003|8126099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|22082099003|18002099003|13003099007|56012099006|261102123227099003|261026130827099003|261022115727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/52ePMLQo+n1uxL+qrVxIAkaRytPuuwvbKIq8VxHvhL/Hc0/1wWcahDaE8alGadjW0A+8ajo7GlBOeIZ9r4fu8hirdeuXXhbJrd7wttG7I3GF2WWN+jkB/MDzBYZYGzZIDcS6ll8TWY4+0t+oWDbMtFtxTJtenVk6EVGSlk5iksL84Fs9DCJxA/6UnImejdcX5T+bM+EvqNMPgy/GWdrILhmI8rFrSbghmwt7csHlZ7eRg4QAGSD9LBqc3L2AcXmASg1bGG2siCerKBOxQJXfNlHon322wkWUkCLnTc1h9W8hT5u9zFe+Lsv3ySB63dwLGfRulDfE7/4Uq3SpQVGa7sY18fKCgGBbeX2dttCee23mndKDnco3cfT0nUi9JPuBnFOmoKP2LdWALSuERVE9omGKj3/U8qawHxbtl31pe9OJxCS8MnojC5kq1TrP30PZH0bhNiKTwzoDqpioEB89ijiPdj6yLgU+gnnHfTSS97GylXhOMcebTmdyvfmHIsI2+XCjDEzw/OCcbyO5g3/pUcN3zZ8SA+8y3E+RTUk5oYJKOORPKdwCd4g5WWmnzdAkJXSd2VGsUjZOmPJZv8ikMzTna1bR4yODmp364TWv7fOkXZZB+KzcEfKmHqgG1iGADhucR1DdA19QedKRgbdAyeUemteoQ5eCLJE0nN1Kno=
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(35042699022)(1800799024)(36860700016)(14060799003)(4143699003)(11063799006)(6133799003)(261009223027099003)(8126099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(22082099003)(18002099003)(13003099007)(56012099006)(261102123227099003)(261026130827099003)(261022115727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1136rEXTWgXuDWxDnUSdfz5rr4tSOFsukmh1KYzabt4ULw+a1j6jUDEBAAfX4qCHhXWXcSQXxyYmS5pIOEDIxY3VvqZ9pffHuQhoas+UaupmAAQt01+VcW1Ip7f+QkA9FSLHr10IsuZI27a59884eeQCVGXgHJpXFT2XBKY7lgikuKaMtHuMm2zYWZhjgDtr5I1lTdkFWHbpiE69xC9jYEWSir2JLcxSwSFqH9RW1bI43wrxPWQrKr2DIoeLPajYZZL4l5MHy4L/L0kbvqDAq4W1g/d1uCF3zv415/u3QpLKMtQNVpG3GWzHvzsbVBl5ThkD93kM1zaEqboIttJ2Drk/15/wtGPiVEfiLpQ/H7iKnMPvYEtk/i/i4MJMNn2mHSaQp5Egwnxjr/ecFBeu63v7pnmMioIb99S50KmmgF5n6nEfy883wE0/refhxasC
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:44:21.2160
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1508f68d-a118-46ef-25b6-08df5470947c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB881213

On 20/11/2026 4:48 pm, Catalin Marinas wrote:
> On Wed, Nov 18, 2026 at 09:41:41PM +0000, Muhammad Usama Anjum wrote:
>> On 16/11/2026 5:41 pm, Catalin Marinas wrote:
>>> On Tue, Sep 22, 2026 at 06:12:28PM +0100, Muhammad Usama Anjum wrote:
>>>> PMD, PUD, P4D and PGD storage are deliberately out of scope. They can be
>>>> converted in later series after the PTE boundary is agreed, avoiding the
>>>> PMD-specific cases that made an all-level conversion difficult to
>>>> review.
> 
> [...]
> 
>>> First, I'd like to see all such on-stack p*d pointers addressed as a
>>> prerequisite (e.g. fix pmd_populate() in __split_huge_zero_page_pmd()).
>>> If for some reason we deem pmd not fixable, I don't like half (or
>>> quarter) baked solutions just addressing the pte.
>>
>> Only pmd pointers conversions may require careful review and some discussion.
>> Other remaining p*d would be straight forward again. I think if I convert
>> everything, we'll have 30-35 patches for generic side only. It would a little
>> time consuming to rebase that again and again.
>>
>> I think, a simpler plan can be to post the pmd pointer conversion series
>> as well  in the open to get better acceptance of this overall effort.
> 
> I didn't ask for the full pmdp conversion but only to see if we can
> remove the on-stack uses first. At a quick grep, there are only a few:
> pmd_populate() on a local pmd_t in __split_huge_zero_page_pmd(),
> __split_huge_pmd_locked() and vmemmap_split_pmd().
> 
>>> Second, we could add a run-time page table check, at least for pmd/pte.
>>> Something like below, gated by CONFIG_PAGE_TABLE_CHECK or
>>> CONFIG_DEBUG_VM (untested and not entirely sure about using
>>> PageTable()):
>>>
>>> static inline void pgtable_ptr_check(struct mm_struct *mm, const void *p)
>>> {
>>> 	if (object_is_on_stack(p)) {
>>> 		WARN_ON_ONCE(1);
>>> 		return;
>>> 	}
>>> 	if (mm != &init_mm && virt_addr_valid(p))
>>> 		WARN_ON_ONCE(!PageTable(virt_to_page(p)));
>>> }
>>
>> s390 already has CONFIG_STRICT_MM_TYPECHECKS, but that only provides type
>> checking for page-table values. It cannot distinguish a pointer to
>> page-table storage from a pointer to a copied value. Consequently, direct
>> dereferences still appear in generic code and can bypass s390’s
>> architecture-specific handling. They have been trying to fix [1] differently.
>>
>> RISC-V has independently encountered the same problem. Some RISC-V
>> platforms must transform page-table entries whenever they are read from
>> or written to hardware page tables, so generic code must consistently
>> use the architecture accessors. They were trying to fix it [2].
> 
> I thought these were about direct dereference of the pointer to pte. We
> could use some sparse annotations like __ptent (already proposed). The
> run-time check is about valid pointer accesses but when the PTE is on
> stack.
> 
>>> You already have some coccinelle patches to make the conversion. Could
>>> we turn them into a coccicheck to detect new uses? With LLM reviews like
>>> Sashiko, we can probably catch new uses violating the requirement (we
>>> need to document it).
>>
>> Coccinelle can identify common syntax, but cannot reliably distinguish the     
>> meaning of two pointers when both are pte_t *.
> 
> No, that's what we'd use a runtime check for. The incomplete types probably
> help, though you can't fully prevent explicit casting.
> 
>>> LLMs and coccicheck won't catch all abuses nor does this series prevent
>>> one from declaring hw_pte_t on the stack.
>>
>> By using Coccinelle and LLMs we can still get regressions which arch-es
>> have been doing over the year.
>>
>> hw_pte_t * makes accidental violations compilation errors in every build.
>> Deliberately declaring hw_pte_t on the stack remains possible, but is explicit
>> and reviewable. (RFC of this series has info on why we aren't using opaque
>> objects.)
> 
> I'm not sure what the conclusion was on opaque hw_pte_t. IIRC Lorenzo
> also proposed a non-opaque type that Ryan agreed to some time ago. IIUC,
> if we take that route, we'd need to go again through all type changes in
> this series. On arm64, some of the functions proposed like hw_pte_val(),
> __pte_from_hw() would need converting again.

I'm forgetting about the exact history. I'd started from the following
opaque type: 

// ptep_t: new opaque type that can't be dereferenced.
struct __ptep_t;
typedef struct __ptep_t *ptep_t;

But people didn't like that this type would hide a pointer inside a
non-pointer looking variable. Also some reviewers thought that it'll
be too much to convert all usages of APIs and even the pte++ at the
same time.

So me and reviewers (including David) had decided that we'll convert
the types first to following (in this series):

typedef struct __hw_pte_t { pte_t __pte; } hw_pte_t;

Then we'll make it opaque. We have a better way to make it opaque now [2].

[1] https://lore.kernel.org/all/a063f6c5-2785-4a9f-8079-25edb3e54cef@arm.com/
[2] https://lore.kernel.org/all/2a84fa4f-655d-4c4d-b6ad-b2ee9d37d972@arm.com 

> 
> IOW, I'm trying to understand the road to get there, like ptep_advance()
> instead of ptep++ and so on.

[2] shows how we'll make the hw_pte_t opaque. It seems straight path after
current series.

> Once we are clear, maybe without a full
> patchset, we can go ahead in steps but at the moment it's not clear to
> me you won't post another conversion like this soon after.

So this seems to be the only disagreement right now. You want that opaque
part should become part of the initial series? While we were thinking
that we'll convert all levels first and then turn them opaque in another series.

> 
> Anyway, that's not my code, so if the mm folk are happy, please go ahead
> with the generic series. I may wait enabling it on arm64 until the
> opaque pte type discussion is settled.

The arm64 is going to be the first user and then others would follow. Generic
side maintainers are happy with the current step by step approach but they
want the arch user first. We are in a deadlock right now.

> 
>>> Once the above are in place, I'd look again at these patches and see
>>> whether they improve code clarity and are worth the churn.
>>>
>>> Maybe an argument in favour of these patchsets is future dynamic support
>>> for FEAT_D128, we'd need to separate the software representation of a
>>> pte from the hardware one but we've done this before (arm32 non-LPAE has
>>> different representations).
>>
>> Yes, that's also the big motivation of this work. We don't want to depend on
>> the config options to turn on/off features. Arch should be able to turn on/off
>> code based on the cpu features.
> 
> It's a lot more work than the pte size here. PTRS_PER_* have different
> values, ptep_advance() would be more dynamic. It's doable but it's a lot
> more involved and I think the types are the least of our problems. I'm
> also waiting to see how many CPUs implement D128 before committing to
> supporting it upstream (it doesn't buy us much anyway).
> 
> Thanks.
> 


-- 
Thanks,
Usama
